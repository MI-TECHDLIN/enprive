package com.example.enprive

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class DeveloperMessageIntentsTest {
    @Test
    fun sanitizeRecipientAcceptsValidEmailsAndRejectsMalformedOrHeaderInjection() {
        assertEquals(
            "privacy@sunnykids.org",
            DeveloperMessageIntents.sanitizeRecipient("  privacy@sunnykids.org  "),
        )
        assertNull(DeveloperMessageIntents.sanitizeRecipient(""))
        assertNull(DeveloperMessageIntents.sanitizeRecipient("   "))
        assertNull(DeveloperMessageIntents.sanitizeRecipient("not-an-email"))
        assertNull(DeveloperMessageIntents.sanitizeRecipient("a@b.com\nBcc:evil@x.com"))
    }

    @Test
    fun normalizeEmailParamsStripsSubjectNewlinesAndAllowsOptionalRecipient() {
        val withRecipient = DeveloperMessageIntents.normalizeEmailParams(
            to = "privacy@sunnykids.org",
            subject = "Privacy questions\nabout SunnyKids",
            body = "Hello SunnyKids team,",
        )
        assertEquals("privacy@sunnykids.org", withRecipient?.recipient)
        assertEquals("Privacy questions about SunnyKids", withRecipient?.subject)
        assertEquals("Hello SunnyKids team,", withRecipient?.body)

        val withoutRecipient = DeveloperMessageIntents.normalizeEmailParams(
            to = "  ",
            subject = "Privacy questions",
            body = "Hello team,",
        )
        assertNull(withoutRecipient?.recipient)
        assertEquals("Privacy questions", withoutRecipient?.subject)

        assertNull(
            DeveloperMessageIntents.normalizeEmailParams(
                to = "privacy@sunnykids.org",
                subject = "Subject",
                body = "   ",
            ),
        )
    }
}

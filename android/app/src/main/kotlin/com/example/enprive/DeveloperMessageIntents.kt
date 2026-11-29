package com.example.enprive

import android.content.Intent
import android.net.Uri

/**
 * Pure intent builders for Enprive's "Ask the app maker" self-send handoff.
 *
 * Enprive never sends emails or messages on the user's behalf: these intents
 * only open Android's share sheet (`ACTION_SEND`) or the user's chosen email
 * app in compose mode (`ACTION_SENDTO` with `mailto:`).
 */
object DeveloperMessageIntents {
    private val safeRecipientPattern = Regex("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")

    data class EmailLaunchParams(
        val recipient: String?,
        val subject: String,
        val body: String,
    )

    fun sanitizeRecipient(raw: String?): String? {
        val trimmed = raw?.trim()?.replace(Regex("[\\r\\n]"), "") ?: return null
        if (trimmed.isEmpty()) return null
        return if (safeRecipientPattern.matches(trimmed)) trimmed else null
    }

    fun normalizeEmailParams(
        to: String?,
        subject: String?,
        body: String?,
    ): EmailLaunchParams? {
        val cleanBody = body?.trim() ?: return null
        if (cleanBody.isEmpty()) return null
        val cleanSubject = subject?.trim()?.replace(Regex("[\\r\\n]+"), " ") ?: ""
        return EmailLaunchParams(
            recipient = sanitizeRecipient(to),
            subject = cleanSubject,
            body = cleanBody,
        )
    }

    fun buildShareIntent(
        subject: String?,
        text: String,
        chooserTitle: String?,
    ): Intent {
        val cleanSubject = subject?.trim()?.replace(Regex("[\\r\\n]+"), " ")
        val sendIntent = Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            if (!cleanSubject.isNullOrEmpty()) {
                putExtra(Intent.EXTRA_SUBJECT, cleanSubject)
            }
            putExtra(Intent.EXTRA_TEXT, text)
        }
        return Intent.createChooser(sendIntent, chooserTitle?.trim()?.ifEmpty { null })
    }

    fun buildEmailComposeIntent(params: EmailLaunchParams): Intent {
        return Intent(Intent.ACTION_SENDTO).apply {
            data = Uri.parse("mailto:")
            if (!params.recipient.isNullOrEmpty()) {
                putExtra(Intent.EXTRA_EMAIL, arrayOf(params.recipient))
            }
            if (params.subject.isNotEmpty()) {
                putExtra(Intent.EXTRA_SUBJECT, params.subject)
            }
            putExtra(Intent.EXTRA_TEXT, params.body)
        }
    }
}

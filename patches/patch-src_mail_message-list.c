$NetBSD$

--- src/mail/message-list.c.orig	2025-11-14 23:44:53.508579303 +0000
+++ src/mail/message-list.c
@@ -770,7 +770,10 @@ get_normalised_string (MessageList *mess
 			subject++;
 
 		string = subject;
-		normalised = g_utf8_collate_key (string, -1);
+		if (!g_utf8_validate (string, -1, NULL))
+			normalised = g_strdup (string);
+		else
+			normalised = g_utf8_collate_key (string, -1);
 	} else {
 		/* because addresses require strings, not collate keys */
 		normalised = g_strdup (string);

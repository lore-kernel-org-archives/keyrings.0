Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140835;
	b=YuW8zaSqAbEOXxiaoJQDp6UkC+QT0PRTZTR+di0lorNiGAWWme44o8nzGtixNDOJ5URc
	 jXQBlbJQJZucGoAvyDnFMb5AxO2BdHhcUL3Tuxrz0M+S4H+ASxG4guP5mQkgJDQpESZKY
	 bPTmRLyT074uRuuKhzuu6nUTN98d96dRFrESuqFTVgTgwkd5y/6WPLowU1nvMBxkAmUtt
	 GDSLZwDmdxzO5TWFXDBirfzFbB5GiFCDY3NRbYe/4kXVZPlzfr4+c5uT7nJg3OSgOyXSh
	 io0jL1HZwER7OquF5cwpmJhG/ZHgwoZ7oqYy6sDwRrYPXZ5BWkryIvzNMGulqYU7Wkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8jwINZemOKt42R0LDZrfsjES4AFkcmPrZMFeH2XUN6o=;
	b=MF1o1xZdVVWoiZlaY1W/VpGvFbKK13e/vjFsejTd5ww+mRSuQ3KSvTU378FxQKDjzTY8
	 txArNjklJfrDmewPh6YPw0fwaad3FCQFUCFbMZq9wq/V1C+CMPjnCoCneDcTR6uJfzRaM
	 HfQYRHRJjKPQIlP6BkLJHlc0zDihK2+FH648LtwqSs5Iol0r38dnVHLJpZ0D5TNAiJnZW
	 MheRUmAqM1I6UJ/ztArPE/euQFcVGuvIXYSSF6dGqZtTAgzzqjDIq2fy0DzjwXpmbi0HU
	 NbagZg4CumBmPB/EdhytglkT+JEP99IHIzJy68a327fXbD2BMFS7154On0DLc0wzKtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkGCA8FZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AD1EF606A31D;
	Sun, 13 Dec 2026 05:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkGCA8FZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F0D431F00936;
	Sun, 13 Dec 2026 05:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140835;
	bh=8jwINZemOKt42R0LDZrfsjES4AFkcmPrZMFeH2XUN6o=;
	h=From:To:Cc:Subject:Date;
	b=mkGCA8FZWKFRClVnfWVo6x4GJ1JluGahxPgsa4Rj3rHuGEpqCJqP743CECkzyrXGO
	 mIHPhax163tfInLKOISNfWqgxTgHZyKYSHH1ponIoOo8Xo+YYL3ww9zEYg87rGZlGU
	 YaGvlNpPDBuseknQyZTIEy9l24OHtAhu6vo6rVv/obpJCZx8QHR9fLvio5KgZnWTRy
	 aahMHVrvMzwfki3Gd51y+CL4QgaYsddiA1gfmMZj0wpRViwEX+VHWt+V/OsWatJI+P
	 l0ljcGtGDRJp/v3eq8xa6u+OskLg7qfQGnw3L6jjhr5npGHngIsWboRjInVs9thaiI
	 M5ZPLm64HgOng==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-integrity@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH] tpm: Re-use struct tpm_buf instances when possible
Date: Sun, 13 Dec 2026 07:44:16 +0200
Message-ID: <20261213054416.676695-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tpm2_flush_context() allocates an 8 KiB buffer for a 14-byte command.
If the allocation fails, the handle remains loaded in the TPM.

Reuse the command buffer from HMAC session setup or trusted key
unsealing for TPM2_FlushContext. Where no buffer is available, use
a stack buffer sized for the command header and handle.

Pass the command buffer to tpm2_load_context() as well so that the
resource manager can restore all objects and sessions in a space
with a single allocation.

Cc: linux-integrity@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm.h                    |   2 +-
 drivers/char/tpm/tpm2-cmd.c               |  12 +-
 drivers/char/tpm/tpm2-sessions.c          | 141 +++++++++++-----------
 drivers/char/tpm/tpm2-space.c             |  42 +++++--
 include/linux/tpm.h                       |   2 +-
 security/keys/trusted-keys/trusted_tpm2.c |  34 ++----
 6 files changed, 120 insertions(+), 113 deletions(-)

diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 212ca2410c93..f2618d590d01 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -135,7 +135,7 @@ int tpm_devs_add(struct tpm_chip *chip);
 void tpm_devs_remove(struct tpm_chip *chip);
 int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 		      unsigned int buf_size, unsigned int *offset);
-int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
+int tpm2_load_context(struct tpm_chip *chip, struct tpm_buf *tbuf, u8 *buf,
 		      unsigned int *offset, u32 *handle);
 
 void tpm_bios_log_setup(struct tpm_chip *chip);
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index d58c306f7d93..45fc827beacd 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -326,22 +326,18 @@ int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 /**
  * tpm2_flush_context() - execute a TPM2_FlushContext command
  * @chip:	TPM chip to use
+ * @buf:	initialized command buffer to overwrite
  * @handle:	context handle
  */
-void tpm2_flush_context(struct tpm_chip *chip, u32 handle)
+void tpm2_flush_context(struct tpm_chip *chip, struct tpm_buf *buf, u32 handle)
 {
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		dev_warn(&chip->dev, "0x%08x was not flushed, out of memory\n",
-			 handle);
+	if (WARN_ON(!buf || (buf->flags & TPM_BUF_INVALID)))
 		return;
-	}
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_FLUSH_CONTEXT);
 	tpm_buf_append_u32(buf, handle);
 
-	tpm_transmit_cmd(chip, buf, 0, "flushing context");
+	tpm_transmit_cmd(chip, buf, 0, "TPM2_FlushContext");
 }
 EXPORT_SYMBOL_GPL(tpm2_flush_context);
 
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index d57f34d817b5..c9f5d65d2397 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -64,6 +64,7 @@
  */
 
 #include "tpm.h"
+#include <linux/overflow.h>
 #include <linux/random.h>
 #include <linux/scatterlist.h>
 #include <linux/unaligned.h>
@@ -421,8 +422,8 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 
-static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
-			       u32 *handle, u8 *name);
+static int tpm2_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
+			       u32 hierarchy, u32 *handle, u8 *name);
 
 /*
  * assume hash sha256 and nonces u, v of size SHA256_DIGEST_SIZE but
@@ -888,7 +889,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	if ((auth->attrs & TPM2_SA_CONTINUE_SESSION) == 0) {
 		if (rc)
 			/* manually close the session if it wasn't consumed */
-			tpm2_flush_context(chip, auth->handle);
+			tpm2_flush_context(chip, buf, auth->handle);
 
 		kfree_sensitive(auth);
 		chip->auth = NULL;
@@ -913,12 +914,15 @@ EXPORT_SYMBOL(tpm_buf_check_hmac_response);
  */
 void tpm2_end_auth_session(struct tpm_chip *chip)
 {
+	DEFINE_RAW_FLEX(struct tpm_buf, buf, data,
+			TPM_HEADER_SIZE + sizeof(u32));
 	struct tpm2_auth *auth = chip->auth;
 
 	if (!auth)
 		return;
 
-	tpm2_flush_context(chip, auth->handle);
+	tpm_buf_init(buf, __struct_size(buf));
+	tpm2_flush_context(chip, buf, auth->handle);
 	kfree_sensitive(auth);
 	chip->auth = NULL;
 }
@@ -952,14 +956,15 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 	return 0;
 }
 
-static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
+static int tpm2_load_null(struct tpm_chip *chip, struct tpm_buf *buf,
+			  u32 *null_key)
 {
 	unsigned int offset = 0; /* dummy offset for null seed context */
 	u8 name[SHA256_DIGEST_SIZE + 2];
 	u32 tmp_null_key;
 	int rc;
 
-	rc = tpm2_load_context(chip, chip->null_key_context, &offset,
+	rc = tpm2_load_context(chip, buf, chip->null_key_context, &offset,
 			       &tmp_null_key);
 	if (rc != -EINVAL) {
 		if (!rc)
@@ -968,7 +973,7 @@ static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
 	}
 
 	/* Try to re-create null key, given the integrity failure: */
-	rc = tpm2_create_primary(chip, TPM2_RH_NULL, &tmp_null_key, name);
+	rc = tpm2_create_primary(chip, buf, TPM2_RH_NULL, &tmp_null_key, name);
 	if (rc)
 		goto err;
 
@@ -980,7 +985,7 @@ static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
 
 	/* Deduce from the name change TPM interference: */
 	dev_err(&chip->dev, "null key integrity check failed\n");
-	tpm2_flush_context(chip, tmp_null_key);
+	tpm2_flush_context(chip, buf, tmp_null_key);
 	rc = -ENODEV;
 
 err:
@@ -991,46 +996,12 @@ static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
 	return rc;
 }
 
-/**
- * tpm2_start_auth_session() - Create an a HMAC authentication session
- * @chip:	A TPM chip
- *
- * Loads the ephemeral key (null seed), and starts an HMAC authenticated
- * session. The null seed is flushed before the return.
- *
- * Returns zero on success, or a POSIX error code.
- */
-int tpm2_start_auth_session(struct tpm_chip *chip)
+static int tpm2_start_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
+				   struct tpm2_auth *auth, u32 null_key)
 {
-	struct tpm_buf *buf __free(kfree) = NULL;
-	struct tpm2_auth *auth;
-	u32 null_key;
 	int rc;
 
-	if (chip->auth) {
-		dev_dbg_once(&chip->dev, "auth session is active\n");
-		return 0;
-	}
-
-	auth = kzalloc_obj(*auth);
-	if (!auth)
-		return -ENOMEM;
-
-	rc = tpm2_load_null(chip, &null_key);
-	if (rc) {
-		kfree_sensitive(auth);
-		return rc;
-	}
-
 	auth->session = TPM_HEADER_SIZE;
-
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		kfree_sensitive(auth);
-		return -ENOMEM;
-	}
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
 	/* salt key handle */
 	tpm_buf_append_u32(buf, null_key);
@@ -1043,11 +1014,9 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 
 	/* append encrypted salt and squirrel away unencrypted in auth */
 	rc = tpm_buf_append_salt(buf, chip, auth);
-	if (rc) {
-		tpm2_flush_context(chip, null_key);
-		kfree_sensitive(auth);
+	if (rc)
 		return rc;
-	}
+
 	/* session type (HMAC, audit or policy) */
 	tpm_buf_append_u8(buf, 0x00 /* HMAC */);
 
@@ -1062,17 +1031,52 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	tpm_buf_append_u16(buf, TPM_ALG_SHA256);
 
 	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, buf, 0, "StartAuthSession"));
-	tpm2_flush_context(chip, null_key);
+	if (rc)
+		return rc;
 
-	if (rc == TPM2_RC_SUCCESS)
-		rc = tpm2_parse_start_auth_session(auth, buf);
+	return tpm2_parse_start_auth_session(auth, buf);
+}
 
-	if (rc == TPM2_RC_SUCCESS) {
-		chip->auth = auth;
+/**
+ * tpm2_start_auth_session() - Create an HMAC authentication session
+ * @chip:	A TPM chip
+ *
+ * Loads the ephemeral key (null seed), and starts an HMAC authenticated
+ * session. The null seed is flushed before the return.
+ *
+ * Returns zero on success, or a POSIX error code.
+ */
+int tpm2_start_auth_session(struct tpm_chip *chip)
+{
+	struct tpm2_auth *auth __free(kfree_sensitive) = NULL;
+	struct tpm_buf *buf __free(kfree) = NULL;
+	u32 null_key;
+	int rc;
+
+	if (chip->auth) {
+		dev_dbg_once(&chip->dev, "auth session is active\n");
 		return 0;
 	}
 
-	kfree_sensitive(auth);
+	auth = kzalloc_obj(*auth);
+	if (!auth)
+		return -ENOMEM;
+
+	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	tpm_buf_init(buf, TPM_BUFSIZE);
+	rc = tpm2_load_null(chip, buf, &null_key);
+	if (rc)
+		return rc;
+
+	rc = tpm2_start_hmac_session(chip, buf, auth, null_key);
+	tpm2_flush_context(chip, buf, null_key);
+
+	if (!rc)
+		chip->auth = no_free_ptr(auth);
+
 	return rc;
 }
 EXPORT_SYMBOL(tpm2_start_auth_session);
@@ -1112,13 +1116,9 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	off_t offset_r = TPM_HEADER_SIZE, offset_t;
 	u16 len = TPM_HEADER_SIZE;
 	u32 total_len = be32_to_cpu(head->length);
-	u32 val, param_len, keyhandle;
+	u32 val, param_len;
 
-	keyhandle = tpm_buf_read_u32(buf, &offset_r);
-	if (handle)
-		*handle = keyhandle;
-	else
-		tpm2_flush_context(chip, keyhandle);
+	*handle = tpm_buf_read_u32(buf, &offset_r);
 
 	param_len = tpm_buf_read_u32(buf, &offset_r);
 	/*
@@ -1268,6 +1268,7 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
  * tpm2_create_primary() - create a primary key using a fixed P-256 template
  *
  * @chip:      the TPM chip to create under
+ * @buf:       initialized command buffer
  * @hierarchy: The hierarchy handle to create under
  * @handle:    The returned volatile handle on success
  * @name:      The name of the returned key
@@ -1284,8 +1285,8 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
  * * -errno	- A system error
  * * TPM_RC	- A TPM error
  */
-static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
-			       u32 *handle, u8 *name)
+static int tpm2_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
+			       u32 hierarchy, u32 *handle, u8 *name)
 {
 	/*
 	 * User space must be able to recreate and certify the NULL primary.
@@ -1318,14 +1319,8 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 		.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
 		.kdf = cpu_to_be16(TPM_ALG_NULL),
 	};
-	struct tpm_buf *buf __free(kfree) = NULL;
 	int rc;
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
 
 	/* primary handle */
@@ -1362,10 +1357,16 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 
 static int tpm2_create_null_primary(struct tpm_chip *chip)
 {
+	struct tpm_buf *buf __free(kfree) = NULL;
 	u32 null_key;
 	int rc;
 
-	rc = tpm2_create_primary(chip, TPM2_RH_NULL, &null_key,
+	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	tpm_buf_init(buf, TPM_BUFSIZE);
+	rc = tpm2_create_primary(chip, buf, TPM2_RH_NULL, &null_key,
 				 chip->null_key_name);
 
 	if (rc == TPM2_RC_SUCCESS) {
@@ -1373,7 +1374,7 @@ static int tpm2_create_null_primary(struct tpm_chip *chip)
 
 		rc = tpm2_save_context(chip, null_key, chip->null_key_context,
 				       sizeof(chip->null_key_context), &offset);
-		tpm2_flush_context(chip, null_key);
+		tpm2_flush_context(chip, buf, null_key);
 	}
 
 	return rc;
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 5b0f233db898..6688b445a970 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -12,16 +12,20 @@
  */
 
 #include <linux/gfp.h>
+#include <linux/overflow.h>
 #include <linux/unaligned.h>
 #include "tpm.h"
 
 static void tpm2_flush_sessions(struct tpm_chip *chip, struct tpm_space *space)
 {
+	DEFINE_RAW_FLEX(struct tpm_buf, buf, data,
+			TPM_HEADER_SIZE + sizeof(u32));
 	int i;
 
+	tpm_buf_init(buf, __struct_size(buf));
 	for (i = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
 		if (space->session_tbl[i])
-			tpm2_flush_context(chip, space->session_tbl[i]);
+			tpm2_flush_context(chip, buf, space->session_tbl[i]);
 	}
 }
 
@@ -55,18 +59,13 @@ void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space)
 	kfree(space->session_buf);
 }
 
-int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
+int tpm2_load_context(struct tpm_chip *chip, struct tpm_buf *tbuf, u8 *buf,
 		      unsigned int *offset, u32 *handle)
 {
 	struct tpm2_context *ctx;
 	unsigned int body_size;
 	int rc;
 
-	struct tpm_buf *tbuf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!tbuf)
-		return -ENOMEM;
-
-	tpm_buf_init(tbuf, TPM_BUFSIZE);
 	tpm_buf_reset(tbuf, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_LOAD);
 
 	ctx = (struct tpm2_context *)&buf[*offset];
@@ -145,15 +144,18 @@ int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 
 void tpm2_flush_space(struct tpm_chip *chip)
 {
+	DEFINE_RAW_FLEX(struct tpm_buf, buf, data,
+			TPM_HEADER_SIZE + sizeof(u32));
 	struct tpm_space *space = &chip->work_space;
 	int i;
 
 	if (!space)
 		return;
 
+	tpm_buf_init(buf, __struct_size(buf));
 	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++)
 		if (space->context_tbl[i] && ~space->context_tbl[i])
-			tpm2_flush_context(chip, space->context_tbl[i]);
+			tpm2_flush_context(chip, buf, space->context_tbl[i]);
 
 	tpm2_flush_sessions(chip, space);
 }
@@ -161,10 +163,20 @@ void tpm2_flush_space(struct tpm_chip *chip)
 static int tpm2_load_space(struct tpm_chip *chip)
 {
 	struct tpm_space *space = &chip->work_space;
+	struct tpm_buf *buf __free(kfree) = NULL;
 	unsigned int offset;
 	int i;
 	int rc;
 
+	if (!memchr_inv(space->context_tbl, 0, sizeof(space->context_tbl)) &&
+	    !memchr_inv(space->session_tbl, 0, sizeof(space->session_tbl)))
+		return 0;
+
+	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	tpm_buf_init(buf, TPM_BUFSIZE);
 	for (i = 0, offset = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
 		if (!space->context_tbl[i])
 			continue;
@@ -175,7 +187,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 			return -EFAULT;
 		}
 
-		rc = tpm2_load_context(chip, space->context_buf, &offset,
+		rc = tpm2_load_context(chip, buf, space->context_buf, &offset,
 				       &space->context_tbl[i]);
 		if (rc)
 			return rc;
@@ -187,7 +199,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 		if (!space->session_tbl[i])
 			continue;
 
-		rc = tpm2_load_context(chip, space->session_buf,
+		rc = tpm2_load_context(chip, buf, space->session_buf,
 				       &offset, &handle);
 		if (rc == -ENOENT) {
 			/* load failed, just forget session */
@@ -359,6 +371,8 @@ static u32 tpm2_map_to_vhandle(struct tpm_space *space, u32 phandle, bool alloc)
 static int tpm2_map_response_header(struct tpm_chip *chip, u32 cc, u8 *rsp,
 				    size_t len)
 {
+	DEFINE_RAW_FLEX(struct tpm_buf, buf, data,
+			TPM_HEADER_SIZE + sizeof(u32));
 	struct tpm_space *space = &chip->work_space;
 	struct tpm_header *header = (struct tpm_header *)rsp;
 	u32 phandle;
@@ -403,7 +417,8 @@ static int tpm2_map_response_header(struct tpm_chip *chip, u32 cc, u8 *rsp,
 
 	return 0;
 out_no_slots:
-	tpm2_flush_context(chip, phandle);
+	tpm_buf_init(buf, __struct_size(buf));
+	tpm2_flush_context(chip, buf, phandle);
 	dev_warn(&chip->dev, "%s: out of slots for 0x%08X\n", __func__,
 		 phandle);
 	return -ENOMEM;
@@ -475,11 +490,14 @@ static int tpm2_map_response_body(struct tpm_chip *chip, u32 cc, u8 *rsp,
 
 static int tpm2_save_space(struct tpm_chip *chip)
 {
+	DEFINE_RAW_FLEX(struct tpm_buf, buf, data,
+			TPM_HEADER_SIZE + sizeof(u32));
 	struct tpm_space *space = &chip->work_space;
 	unsigned int offset;
 	int i;
 	int rc;
 
+	tpm_buf_init(buf, __struct_size(buf));
 	for (i = 0, offset = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
 		if (!(space->context_tbl[i] && ~space->context_tbl[i]))
 			continue;
@@ -493,7 +511,7 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		} else if (rc)
 			return rc;
 
-		tpm2_flush_context(chip, space->context_tbl[i]);
+		tpm2_flush_context(chip, buf, space->context_tbl[i]);
 		space->context_tbl[i] = ~0;
 	}
 
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 0f97abc82846..9afe37355749 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -253,7 +253,7 @@ extern int tpm_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 			  struct tpm_digest *digests);
 extern int tpm_get_random(struct tpm_chip *chip, u8 *data, size_t max);
 extern struct tpm_chip *tpm_default_chip(void);
-void tpm2_flush_context(struct tpm_chip *chip, u32 handle);
+void tpm2_flush_context(struct tpm_chip *chip, struct tpm_buf *buf, u32 handle);
 int tpm2_find_hash_alg(unsigned int crypto_id);
 
 static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 30188a0ec676..ccd0a0364b2b 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -372,6 +372,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
  * tpm2_load_cmd() - execute a TPM2_Load command
  *
  * @chip: TPM chip to use
+ * @buf: initialized command buffer
  * @payload: the key data in clear and encrypted form
  * @options: authentication values and other options
  * @blob_handle: returned blob handle
@@ -381,14 +382,13 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
  *        -EPERM on tpm error status.
  *        < 0 error from tpm_send.
  */
-static int tpm2_load_cmd(struct tpm_chip *chip,
+static int tpm2_load_cmd(struct tpm_chip *chip, struct tpm_buf *buf,
 			 struct trusted_key_payload *payload,
 			 struct trusted_key_options *options,
 			 u32 *blob_handle)
 {
 	u8 *blob_ref __free(kfree) = NULL;
 	struct trusted_key_tpm *private = options->private;
-	struct tpm_buf *buf __free(kfree) = NULL;
 	unsigned int private_len;
 	unsigned int public_len;
 	unsigned int blob_len;
@@ -443,13 +443,6 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		tpm2_end_auth_session(chip);
-		return -ENOMEM;
-	}
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
 
 	rc = tpm_buf_append_name(chip, buf, private->keyhandle, NULL);
@@ -483,6 +476,7 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
  * tpm2_unseal_cmd() - execute a TPM2_Unseal command
  *
  * @chip: TPM chip to use
+ * @buf: initialized command buffer
  * @payload: the key data in clear and encrypted form
  * @options: authentication values and other options
  * @blob_handle: blob handle
@@ -491,14 +485,13 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
  *         -EPERM on tpm error status
  *         < 0 error from tpm_send
  */
-static int tpm2_unseal_cmd(struct tpm_chip *chip,
+static int tpm2_unseal_cmd(struct tpm_chip *chip, struct tpm_buf *buf,
 			   struct trusted_key_payload *payload,
 			   struct trusted_key_options *options,
 			   u32 blob_handle)
 {
 	struct trusted_key_tpm *private = options->private;
 	struct tpm_header *head;
-	struct tpm_buf *buf __free(kfree) = NULL;
 	u16 data_len;
 	int offset;
 	u8 *data;
@@ -508,13 +501,6 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		tpm2_end_auth_session(chip);
-		return -ENOMEM;
-	}
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
 
 	rc = tpm_buf_append_name(chip, buf, blob_handle, NULL);
@@ -599,19 +585,25 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
 			struct trusted_key_payload *payload,
 			struct trusted_key_options *options)
 {
+	struct tpm_buf *buf __free(kfree_sensitive) = NULL;
 	u32 blob_handle;
 	int rc;
 
+	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	tpm_buf_init(buf, TPM_BUFSIZE);
 	rc = tpm_try_get_ops(chip);
 	if (rc)
 		return rc;
 
-	rc = tpm2_load_cmd(chip, payload, options, &blob_handle);
+	rc = tpm2_load_cmd(chip, buf, payload, options, &blob_handle);
 	if (rc)
 		goto out;
 
-	rc = tpm2_unseal_cmd(chip, payload, options, blob_handle);
-	tpm2_flush_context(chip, blob_handle);
+	rc = tpm2_unseal_cmd(chip, buf, payload, options, blob_handle);
+	tpm2_flush_context(chip, buf, blob_handle);
 
 out:
 	tpm_put_ops(chip);

base-commit: 487cdc4a425e6115d9c74412341a173c63f6375b
prerequisite-patch-id: 73c37e8440e809af6a5b4434595286bad5028650
-- 
2.47.3


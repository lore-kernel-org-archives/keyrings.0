Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214674;
	b=xGTHNKIW+oU0/yTjUOCRSDCcYpSwreq0nnv9g+p0E5vuaErmtmTKEiE4UBu5s+UeNIsR
	 kBPuc7odL8YIEWFSdOSE6BebOVmr39i5NqTP7MWHYub5glLH+JFHXOnvJdwp8C08qfnsD
	 6QqA70Zdb5PJ5n+nt9GBS6q298T1zW9n3YCJCYIksP6Ha91MjgQ1Js9H50G0r1F/qi+kE
	 VMF6aQ9e2ezu5rkvHCPNq+HzV2ESRUPCshofdhCfjtAQI1LLRIMUUvjiDPeQqeWHCnwTT
	 3yvS5nFDMG9iW6dcb5BKZJIwkCVAsdMHx5NJ5gkrMuv0glPFwqFhIz+R1TVqtkOY3wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=B1XzdC75KI/B9oKw8PPBMlcnWHguGHwTp6fqJdbZaG0=;
	b=yovLL/+iABvQ5/JKnvxJ8uCokww1BUbC7BX117IC1XWWxVt9/Ma0JAOm6hzsZjJ6rI9h
	 SkMwB7XQUGMiKJc2+uBxfWRqYrSEAbFw+RCIiZO00TD0xo6IJ/7FdQrPOLeSbUVvNNSKW
	 MX7ySBYXKDHeMGS1saX1LZc6GAmKEdoD9ZIgMnSryOZX5LuY3MyWdjey0RzncZE45gFvu
	 VLINjXyixwUmvaQ86wCCtjZk4+Y6Hy1cuL6fBOxJHhArGoaDbBBl5/jFWFrRfhDwJ2h3t
	 sBWKqRvSXHDwMXTMVjMAxCE7hd2iOzL6dbKVS3iQyll1mwyf0/AWu1GUf9n3YA3zqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtjXV58Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F1EB8606B425;
	Mon, 14 Dec 2026 02:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtjXV58Z
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2044A1F01564;
	Mon, 14 Dec 2026 02:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214673;
	bh=B1XzdC75KI/B9oKw8PPBMlcnWHguGHwTp6fqJdbZaG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MtjXV58ZDKYhA0uc4OuUvFkvZ3tA+clODH2bLp7d386OKslOqsdOswsq3qRRfoRmS
	 9xlFtpRuQAe5IdwoTMxILH00ZSMXR/Ew8MHu3Gn4JPxzRRffXyXiK+zXgCqpmBLHxs
	 ejz0Pn9Kp6kU9IdoZBWLBoGYF+WLhbJLUT2VjxbLlbHSGzWtRc2X/BMscZz7JfWtVR
	 XgLsnO5nj+xgOdVnTbBe+ih4CBM6uwDDfdl/Dy3WpicTOrH5AqgeeW8n1wwVzROelm
	 Ulf5nmpxCxJyFDt1IBAjJ7yoo9lNkm5RTc8yrJFf1h+bTxT0+3isp9aMCbY3t1hnXK
	 rfWx0/xWa/crA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Justin Stitt <justinstitt@google.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH v2 21/32] tpm2-sessions: Add SHA-256 policy sessions
Date: Mon, 14 Dec 2026 04:14:08 +0200
Message-ID: <20261214021420.1799762-22-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214021420.1799762-1-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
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

TPMKey policies need a policy session rather than an HMAC session.
Share the StartAuthSession command and validate the returned session
handle and nonce before publishing the session. Rename the shared
key derivation helper to tpm2_kdfa().

Track PolicyAuthValue sessions for HMAC authorization. Return only the
handle for other policies so a separate salted HMAC session can encrypt
the response.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-sessions.c | 183 ++++++++++++++++++-------------
 include/linux/tpm.h              |  10 +-
 2 files changed, 109 insertions(+), 84 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index ffd3668d3496..ba245efa1565 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -401,9 +401,9 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
 /*
  * assume hash sha256 and nonces u, v of size SHA256_DIGEST_SIZE but
- * otherwise standard tpm2_KDFa.  Note output is in bytes not bits.
+ * otherwise standard KDFa.  Note output is in bytes not bits.
  */
-static void tpm2_KDFa(u8 *key, u32 key_len, const char *label, u8 *u,
+static void tpm2_kdfa(u8 *key, u32 key_len, const char *label, u8 *u,
 		      u8 *v, u32 bytes, u8 *out)
 {
 	u32 counter = 1;
@@ -684,7 +684,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 		u16 len;
 
 		/* need key and IV */
-		tpm2_KDFa(auth->session_key, SHA256_DIGEST_SIZE
+		tpm2_kdfa(auth->session_key, SHA256_DIGEST_SIZE
 			  + auth->passphrase_len, "CFB", auth->our_nonce,
 			  auth->tpm_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
 			  auth->scratch);
@@ -867,7 +867,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 #ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
 		/* need key and IV */
-		tpm2_KDFa(auth->session_key, SHA256_DIGEST_SIZE
+		tpm2_kdfa(auth->session_key, SHA256_DIGEST_SIZE
 			  + auth->passphrase_len, "CFB", auth->tpm_nonce,
 			  auth->our_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
 			  auth->scratch);
@@ -924,39 +924,38 @@ void tpm2_end_auth_session(struct tpm_chip *chip)
 }
 EXPORT_SYMBOL(tpm2_end_auth_session);
 
-#ifdef CONFIG_TCG_TPM2_HMAC
-static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
-					 struct tpm_buf *buf)
+static int tpm2_parse_start_auth_session(struct tpm_chip *chip,
+					 struct tpm2_auth *auth,
+					 struct tpm_buf *buf, u8 type)
 {
-	struct tpm_header *head = (struct tpm_header *)buf->data;
-	u32 tot_len = be32_to_cpu(head->length);
 	off_t offset = TPM_HEADER_SIZE;
-	u16 val;
-
-	/* we're starting after the header so adjust the length */
-	tot_len -= TPM_HEADER_SIZE;
-
-	/* should have handle plus nonce */
-	if (tot_len != 4 + 2 + sizeof(auth->tpm_nonce))
-		return -EINVAL;
+	u16 nonce_len;
 
 	if (!tpm_buf_read_u32(buf, &offset, &auth->handle))
 		return -EIO;
+	if (tpm2_handle_mso(auth->handle) !=
+	    (type == TPM2_SE_POLICY ? TPM2_MSO_POLICY : TPM2_MSO_SESSION))
+		return -EIO;
 
-	if (!tpm_buf_read_u16(buf, &offset, &val))
+	if (!tpm_buf_read_u16(buf, &offset, &nonce_len) ||
+	    nonce_len != sizeof(auth->tpm_nonce) ||
+	    offset + nonce_len != tpm_buf_length(buf)) {
+		tpm2_flush_context(chip, auth->handle);
 		return -EIO;
+	}
 
-	if (val != sizeof(auth->tpm_nonce))
-		return -EINVAL;
-	memcpy(auth->tpm_nonce, &buf->data[offset], sizeof(auth->tpm_nonce));
-	/* now compute the session key from the nonces */
-	tpm2_KDFa(auth->salt, sizeof(auth->salt), "ATH", auth->tpm_nonce,
-		  auth->our_nonce, sizeof(auth->session_key),
-		  auth->session_key);
+	memcpy(auth->tpm_nonce, &buf->data[offset], nonce_len);
+#ifdef CONFIG_TCG_TPM2_HMAC
+	if (auth->salted)
+		tpm2_kdfa(auth->salt, sizeof(auth->salt), "ATH", auth->tpm_nonce,
+			  auth->our_nonce, sizeof(auth->session_key),
+			  auth->session_key);
+#endif
 
 	return 0;
 }
 
+#ifdef CONFIG_TCG_TPM2_HMAC
 static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
 {
 	unsigned int offset = 0; /* dummy offset for null seed context */
@@ -995,94 +994,126 @@ static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
 	}
 	return rc;
 }
+#endif /* CONFIG_TCG_TPM2_HMAC */
 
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
+static int tpm2_start_session(struct tpm_chip *chip, u8 type, bool track,
+			      u32 *handle)
 {
 	struct tpm_buf *buf __free(kfree) = NULL;
 	struct tpm2_auth *auth;
-	u32 null_key;
+	u32 null_key = TPM2_RH_NULL;
 	int rc;
 
-	if (chip->auth) {
-		dev_dbg_once(&chip->dev, "auth session is active\n");
-		return 0;
-	}
-
 	auth = kzalloc_obj(*auth);
 	if (!auth)
 		return -ENOMEM;
 
-	rc = tpm2_load_null(chip, &null_key);
-	if (rc) {
-		kfree_sensitive(auth);
-		return rc;
-	}
-
 	auth->session = TPM_HEADER_SIZE;
-	auth->salted = true;
-
+	auth->salted = track && IS_ENABLED(CONFIG_TCG_TPM2_HMAC);
 	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
 	if (!buf) {
-		kfree_sensitive(auth);
-		return -ENOMEM;
+		rc = -ENOMEM;
+		goto out;
 	}
 
+#ifdef CONFIG_TCG_TPM2_HMAC
+	if (auth->salted) {
+		rc = tpm2_load_null(chip, &null_key);
+		if (rc)
+			goto out;
+	}
+#endif
+
 	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
-	/* salt key handle */
 	tpm_buf_append_u32(buf, null_key);
-	/* bind key handle */
 	tpm_buf_append_u32(buf, TPM2_RH_NULL);
-	/* nonce caller */
 	get_random_bytes(auth->our_nonce, sizeof(auth->our_nonce));
 	tpm_buf_append_u16(buf, sizeof(auth->our_nonce));
 	tpm_buf_append(buf, auth->our_nonce, sizeof(auth->our_nonce));
 
-	/* append encrypted salt and squirrel away unencrypted in auth */
-	rc = tpm_buf_append_salt(buf, chip, auth);
-	if (rc) {
-		tpm2_flush_context(chip, null_key);
-		kfree_sensitive(auth);
-		return rc;
+#ifdef CONFIG_TCG_TPM2_HMAC
+	if (auth->salted) {
+		rc = tpm_buf_append_salt(buf, chip, auth);
+		if (rc) {
+			tpm2_flush_context(chip, null_key);
+			goto out;
+		}
+	}
+#endif
+	if (!auth->salted)
+		tpm_buf_append_u16(buf, 0);
+
+	tpm_buf_append_u8(buf, type);
+	if (auth->salted) {
+		tpm_buf_append_u16(buf, TCG_ALG_AES);
+		tpm_buf_append_u16(buf, AES_KEY_BITS);
+		tpm_buf_append_u16(buf, TCG_ALG_CFB);
+	} else {
+		tpm_buf_append_u16(buf, TCG_ALG_NULL);
 	}
-	/* session type (HMAC, audit or policy) */
-	tpm_buf_append_u8(buf, TPM2_SE_HMAC);
-
-	/* symmetric encryption parameters */
-	/* symmetric algorithm */
-	tpm_buf_append_u16(buf, TCG_ALG_AES);
-	/* bits for symmetric algorithm */
-	tpm_buf_append_u16(buf, AES_KEY_BITS);
-	/* symmetric algorithm mode (must be CFB) */
-	tpm_buf_append_u16(buf, TCG_ALG_CFB);
-	/* hash algorithm for session */
 	tpm_buf_append_u16(buf, TCG_ALG_SHA256);
 
 	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, buf, 0, "StartAuthSession"));
-	tpm2_flush_context(chip, null_key);
+	if (auth->salted)
+		tpm2_flush_context(chip, null_key);
+	if (rc)
+		goto out;
 
-	if (rc == TPM2_RC_SUCCESS)
-		rc = tpm2_parse_start_auth_session(auth, buf);
+	rc = tpm2_parse_start_auth_session(chip, auth, buf, type);
+	if (rc)
+		goto out;
 
-	if (rc == TPM2_RC_SUCCESS) {
+	if (handle)
+		*handle = auth->handle;
+	if (track) {
 		chip->auth = auth;
 		return 0;
 	}
-
+out:
 	kfree_sensitive(auth);
 	return rc;
 }
+
+/**
+ * tpm2_start_auth_session() - Start or reuse a salted HMAC session
+ * @chip: TPM chip
+ *
+ * Return: 0 on success or if bus protection is disabled, or a negative errno.
+ */
+int tpm2_start_auth_session(struct tpm_chip *chip)
+{
+	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) || chip->auth)
+		return 0;
+
+	return tpm2_start_session(chip, TPM2_SE_HMAC, true, NULL);
+}
 EXPORT_SYMBOL(tpm2_start_auth_session);
 
+/**
+ * tpm2_start_policy_session() - Start a SHA-256 policy session
+ * @chip: TPM chip
+ * @auth_value: Track the session for PolicyAuthValue HMAC authorization
+ * @handle: Returned policy session handle
+ *
+ * A tracked session replaces the chip's cached authorization session. It is
+ * salted when bus protection is enabled. The caller must end it with
+ * tpm2_end_auth_session(). An untracked session remains unsalted and must be
+ * flushed by the caller with tpm2_flush_context().
+ *
+ * Return: 0 on success or a negative errno.
+ */
+int tpm2_start_policy_session(struct tpm_chip *chip, bool auth_value,
+			      u32 *handle)
+{
+	if (auth_value)
+		tpm2_end_auth_session(chip);
+
+	return tpm2_start_session(chip, TPM2_SE_POLICY, auth_value, handle);
+}
+EXPORT_SYMBOL_GPL(tpm2_start_policy_session);
+
+#ifdef CONFIG_TCG_TPM2_HMAC
 static int tpm2_create_null_primary(struct tpm_chip *chip)
 {
 	u32 null_key;
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index a333a89f854f..f6869306cb6e 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -305,15 +305,9 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
 			 u8 *passphrase, int passphraselen);
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 int tpm2_start_auth_session(struct tpm_chip *chip);
-#else
-static inline int tpm2_start_auth_session(struct tpm_chip *chip)
-{
-	return 0;
-}
-#endif
-
+int tpm2_start_policy_session(struct tpm_chip *chip, bool auth_value,
+			      u32 *handle);
 int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
 int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 				int rc);
-- 
2.47.3


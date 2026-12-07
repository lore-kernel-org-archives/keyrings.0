Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661413;
	b=3gisuiQCTrQ2TxXWoPCT/dshiBQtk/GrxsOKIeDG2tO5eL0hP19yAn6Ydk6puAET6XWp
	 8m57N6KsDkwmYiZAUO7edlwk5W7GqcipnO5AJZCnJL70Oyu1I1QxlT2TVaAdvx+bDH34w
	 6KVxI+zlI7XW4PBU9WFFgsO98xeuFTpbXP2quNQsUodaQqbEHViga/l+kCmyNCdMeYHG+
	 rYHzmSUxGfUYRM/MkwDuDfp0QSn/tc3JcinlBsmRCQXIRWCC9m0WsRLhZtUh40COooXgT
	 D8QGH4+nxj2S70iZmuHTHDdLjidkSrZjGVu+TDZVepHzDhzUyTs1wxRLnncoFk38XEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cTW5KysLNideTX3Y5KXdUZaPrTRrqksF6HhZ1PbXFM8=;
	b=JNTx7qeqU0vsHhRaeWfMq21Bkg0+hGVfxoJ8o/bKb861UOFe88fQWOwXECUzYsPiG/E9
	 oRDT/LyYEdygttlkNe+8Htfk1zdHjzBdnvU5V1ciIjSP+BjjtjXCkY3y95QSrHtiqASZN
	 1h21oBCqlMKwTkKkwiYQXOZkyDnwdA/kU8Yg2o8vSYZzLttXylE9h7bgljqTR/KFIWUyh
	 GNM6M93FB1ucm0TtxZ+TRvy1ltPTiQjEljkk1md6ftpJ9KM91LoTHpNKbD/p/7TOq3fDh
	 dwBMW7rAk9ZR/9e0GMGX3WnPYyoxsNbJttCgwEMQgeRqPFsarWKlm+NsYZs/s3P4i5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTEOc63K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0410F606A31D;
	Mon,  7 Dec 2026 16:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTEOc63K
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1D1961F00936;
	Mon,  7 Dec 2026 16:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661412;
	bh=cTW5KysLNideTX3Y5KXdUZaPrTRrqksF6HhZ1PbXFM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kTEOc63KhBDrUJTbHPAdrFxGyw+FZaSh1V+nEGeAeJuZuU6qIRLM9cU84C4gH82uM
	 qM3xSedwKJc+GlOXcDegFHV+t2WsnDyuxmEoly5ggVvi4ePebEZCaWHt9+XrX83GvS
	 oMmHxVaAZz4WI/RXDaJbalmQ4QoTSRTxcveCMKQsyoP26OHVMBtoxf0RNzLCPAjwXn
	 OB//JrCrqvc0LY3zrOH5mjqqmVSRVtAgkDTOeoFeDNQetXrBwIyu3PFeSL+Y1knTl1
	 YRB3DnRusCMlPGz+tTDlMuwuS+XhfRrSIp5Yc7IIz+SNvR5+3tVOzjBRjZYf1C5WeG
	 NTrjSipcAysVw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Gary Guo <gary@garyguo.net>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: [PATCH 11/14] tpm2-sessions: Add SHA-256 policy sessions
Date: Mon,  7 Dec 2026 18:35:51 +0200
Message-ID: <20261207163555.1045690-12-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207163555.1045690-1-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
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

TPMKey policy authorization needs a policy session and may require
command and response HMACs even without TPM bus protection.

Reuse the SHA-256 authorization machinery for salted and unsalted policy
sessions. Allow an untracked policy session so a separate salted HMAC
session can encrypt responses without using the object authValue.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/Kconfig                  |   2 +-
 drivers/char/tpm/tpm-chip.c               |   2 -
 drivers/char/tpm/tpm2-sessions.c          | 219 +++++++++++++---------
 include/linux/tpm.h                       |  41 +---
 security/keys/trusted-keys/trusted_tpm2.c |  17 +-
 5 files changed, 141 insertions(+), 140 deletions(-)

diff --git a/drivers/char/tpm/Kconfig b/drivers/char/tpm/Kconfig
index c753cf230e96..b2f35c76c6b4 100644
--- a/drivers/char/tpm/Kconfig
+++ b/drivers/char/tpm/Kconfig
@@ -10,6 +10,7 @@ menuconfig TCG_TPM
 	select CRYPTO
 	select CRYPTO_HASH_INFO
 	select CRYPTO_LIB_SHA256
+	select CRYPTO_LIB_UTILS
 	help
 	  If you have a TPM security chip in your system, which
 	  implements the Trusted Computing Group's specification,
@@ -33,7 +34,6 @@ config TCG_TPM2_HMAC
 	default n
 	select CRYPTO_ECDH
 	select CRYPTO_LIB_AESCFB
-	select CRYPTO_LIB_UTILS
 	help
 	  Setting this causes us to deploy a scheme which uses request
 	  and response HMACs in addition to encryption for
diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 0be5dbfaa72e..19c2726038b9 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -222,9 +222,7 @@ static void tpm_dev_release(struct device *dev)
 
 	kfree(chip->work_space.context_buf);
 	kfree(chip->work_space.session_buf);
-#ifdef CONFIG_TCG_TPM2_HMAC
 	kfree_sensitive(chip->auth);
-#endif
 	kfree(chip);
 }
 
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 69e772e61db8..9f2ff78e7fdc 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -130,6 +130,7 @@ struct tpm2_auth {
 	/* saved session attributes: */
 	u8 attrs;
 	__be32 ordinal;
+	bool salted;
 
 	/*
 	 * memory for three authorization handles.  We know them by
@@ -140,7 +141,6 @@ struct tpm2_auth {
 	u16 name_size_tbl[AUTH_MAX_NAMES];
 };
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 /*
  * Name Size based on TPM algorithm (assumes no hash bigger than 255)
  */
@@ -229,7 +229,6 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	return name_size_alg;
 }
 EXPORT_SYMBOL_GPL(tpm2_read_public);
-#endif /* CONFIG_TCG_TPM2_HMAC */
 
 /**
  * tpm_buf_append_name() - Append a handle and store TPM name
@@ -254,18 +253,15 @@ EXPORT_SYMBOL_GPL(tpm2_read_public);
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 			u32 handle, u8 *name, u16 name_size)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
 	struct tpm2_auth *auth;
 	int slot;
 	int ret;
-#endif
 
 	if (!tpm2_chip_auth(chip)) {
 		tpm_buf_append_handle(buf, handle);
 		return 0;
 	}
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 	slot = (tpm_buf_length(buf) - TPM_HEADER_SIZE) / 4;
 	if (slot >= AUTH_MAX_NAMES) {
 		dev_err(&chip->dev, "too many handles\n");
@@ -287,14 +283,11 @@ int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 	auth->session += 4;
 	memcpy(auth->name[slot], name, name_size);
 	auth->name_size_tbl[slot] = name_size;
-#endif
 	return 0;
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 err:
 	tpm2_end_auth_session(chip);
 	return ret;
-#endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_name);
 
@@ -353,18 +346,15 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 				 u8 attributes, u8 *passphrase,
 				 int passphrase_len)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
 	u8 nonce[SHA256_DIGEST_SIZE];
 	struct tpm2_auth *auth;
 	u32 len;
-#endif
 
 	if (!tpm2_chip_auth(chip)) {
 		tpm_buf_append_auth(chip, buf, passphrase, passphrase_len);
 		return;
 	}
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 	/* The first write to /dev/tpm{rm0} will flush the session. */
 	attributes |= TPM2_SA_CONTINUE_SESSION;
 
@@ -407,7 +397,6 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 	/* and put a placeholder for the hmac */
 	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
 	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
-#endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
@@ -567,6 +556,19 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
 	crypto_free_kpp(kpp);
 	return rc;
 }
+#endif /* CONFIG_TCG_TPM2_HMAC */
+
+static void tpm2_auth_hmac_init(struct hmac_sha256_ctx *hctx,
+				const struct tpm2_auth *auth)
+{
+	if (auth->salted)
+		hmac_sha256_init_usingrawkey(hctx, auth->session_key,
+					     sizeof(auth->session_key) +
+					     auth->passphrase_len);
+	else
+		hmac_sha256_init_usingrawkey(hctx, auth->passphrase,
+					     auth->passphrase_len);
+}
 
 /**
  * tpm_buf_fill_hmac_session() - finalize the session HMAC
@@ -598,10 +600,8 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	struct hmac_sha256_ctx hctx;
 	int ret;
 
-	if (!auth) {
-		ret = -EIO;
-		goto err;
-	}
+	if (!auth)
+		return IS_ENABLED(CONFIG_TCG_TPM2_HMAC) ? -EIO : 0;
 
 	/* save the command code in BE format */
 	auth->ordinal = head->ordinal;
@@ -678,6 +678,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	}
 
 	/* encrypt before HMAC */
+#ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_DECRYPT) {
 		u16 len;
 
@@ -699,6 +700,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 		/* reset p to beginning of parameters for HMAC */
 		offset_p -= 2;
 	}
+#endif
 
 	sha256_init(&sctx);
 	/* ordinal is already BE */
@@ -712,9 +714,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	sha256_final(&sctx, cphash);
 
 	/* now calculate the hmac */
-	hmac_sha256_init_usingrawkey(&hctx, auth->session_key,
-				     sizeof(auth->session_key) +
-					     auth->passphrase_len);
+	tpm2_auth_hmac_init(&hctx, auth);
 	hmac_sha256_update(&hctx, cphash, sizeof(cphash));
 	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
 	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
@@ -849,13 +849,11 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	sha256_final(&sctx, rphash);
 
 	/* now calculate the hmac */
-	hmac_sha256_init_usingrawkey(&hctx, auth->session_key,
-				     sizeof(auth->session_key) +
-					     auth->passphrase_len);
+	tpm2_auth_hmac_init(&hctx, auth);
 	hmac_sha256_update(&hctx, rphash, sizeof(rphash));
 	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
 	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
-	hmac_sha256_update(&hctx, &auth->attrs, 1);
+	hmac_sha256_update(&hctx, &session_attrs, 1);
 	/* we're done with the rphash, so put our idea of the hmac there */
 	hmac_sha256_final(&hctx, rphash);
 	if (crypto_memneq(rphash, &buf->data[offset_s], SHA256_DIGEST_SIZE)) {
@@ -865,6 +863,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	rc = 0;
 
 	/* now do response decryption */
+#ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
 		/* need key and IV */
 		tpm2_KDFa(auth->session_key, SHA256_DIGEST_SIZE
@@ -882,6 +881,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 			       &buf->data[offset_p], len,
 			       auth->scratch + AES_KEY_BYTES);
 	}
+#endif
 
  out:
 	if ((auth->attrs & TPM2_SA_CONTINUE_SESSION) == 0) {
@@ -923,38 +923,38 @@ void tpm2_end_auth_session(struct tpm_chip *chip)
 }
 EXPORT_SYMBOL(tpm2_end_auth_session);
 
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
+		tpm2_KDFa(auth->salt, sizeof(auth->salt), "ATH", auth->tpm_nonce,
+			  auth->our_nonce, sizeof(auth->session_key),
+			  auth->session_key);
+#endif
 
 	return 0;
 }
 
+#ifdef CONFIG_TCG_TPM2_HMAC
 static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
 {
 	unsigned int offset = 0; /* dummy offset for null seed context */
@@ -993,93 +993,126 @@ static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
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
-
+	auth->salted = track && IS_ENABLED(CONFIG_TCG_TPM2_HMAC);
 	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
 	if (!buf) {
-		kfree_sensitive(auth);
-		return -ENOMEM;
+		rc = -ENOMEM;
+		goto out;
+	}
+
+#ifdef CONFIG_TCG_TPM2_HMAC
+	if (auth->salted) {
+		rc = tpm2_load_null(chip, &null_key);
+		if (rc)
+			goto out;
 	}
+#endif
 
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
+		tpm_buf_append_u16(buf, TPM_ALG_AES);
+		tpm_buf_append_u16(buf, AES_KEY_BITS);
+		tpm_buf_append_u16(buf, TPM_ALG_CFB);
+	} else {
+		tpm_buf_append_u16(buf, TPM_ALG_NULL);
 	}
-	/* session type (HMAC, audit or policy) */
-	tpm_buf_append_u8(buf, TPM2_SE_HMAC);
-
-	/* symmetric encryption parameters */
-	/* symmetric algorithm */
-	tpm_buf_append_u16(buf, TPM_ALG_AES);
-	/* bits for symmetric algorithm */
-	tpm_buf_append_u16(buf, AES_KEY_BITS);
-	/* symmetric algorithm mode (must be CFB) */
-	tpm_buf_append_u16(buf, TPM_ALG_CFB);
-	/* hash algorithm for session */
 	tpm_buf_append_u16(buf, TPM_ALG_SHA256);
 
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
index 2230ff848561..f6869306cb6e 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -163,8 +163,8 @@ struct tpm_chip {
 	u8 null_key_name[TPM2_NULL_NAME_SIZE];
 	u8 null_ec_key_x[EC_PT_SZ];
 	u8 null_ec_key_y[EC_PT_SZ];
-	struct tpm2_auth *auth;
 #endif
+	struct tpm2_auth *auth;
 };
 
 static inline enum tpm2_mso_type tpm2_handle_mso(u32 handle)
@@ -294,11 +294,7 @@ static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
 
 static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
 	return chip->auth;
-#else
-	return NULL;
-#endif
 }
 
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
@@ -309,44 +305,13 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
 			 u8 *passphrase, int passphraselen);
 
-#ifdef CONFIG_TCG_TPM2_HMAC
-
 int tpm2_start_auth_session(struct tpm_chip *chip);
+int tpm2_start_policy_session(struct tpm_chip *chip, bool auth_value,
+			      u32 *handle);
 int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
 int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 				int rc);
 void tpm2_end_auth_session(struct tpm_chip *chip);
 int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
-#else
-#include <linux/unaligned.h>
-
-static inline int tpm2_start_auth_session(struct tpm_chip *chip)
-{
-	return 0;
-}
-static inline void tpm2_end_auth_session(struct tpm_chip *chip)
-{
-}
-
-static inline int tpm_buf_fill_hmac_session(struct tpm_chip *chip,
-					    struct tpm_buf *buf)
-{
-	return 0;
-}
-
-static inline int tpm_buf_check_hmac_response(struct tpm_chip *chip,
-					      struct tpm_buf *buf,
-					      int rc)
-{
-	return rc;
-}
-
-static inline int tpm2_read_public(struct tpm_chip *chip, u32 handle,
-				   void *name)
-{
-	put_unaligned_be32(handle, name);
-	return sizeof(u32);
-}
-#endif	/* CONFIG_TCG_TPM2_HMAC */
 
 #endif
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 95d9a1cd52de..a8bcb40bd50e 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -265,6 +265,10 @@ static int tpm2_load_parent(struct tpm_chip *chip, u32 parent, u32 *handle,
 
 	if (tpm2_handle_mso(parent) != TPM2_MSO_PERMANENT) {
 		*handle = parent;
+		if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+			*name_size = 0;
+			return 0;
+		}
 		rc = tpm2_read_public(chip, parent, name);
 		if (rc < 0)
 			return rc;
@@ -599,15 +603,16 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
 	struct tpm_buf *buf __free(kfree) = NULL;
 	unsigned int data_len;
-	u16 blob_name_size;
+	u16 blob_name_size = 0;
 	u8 *data;
 	int rc;
 
-	rc = tpm2_read_public(chip, blob_handle, blob_name);
-	if (rc < 0)
-		return rc;
-
-	blob_name_size = rc;
+	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+		rc = tpm2_read_public(chip, blob_handle, blob_name);
+		if (rc < 0)
+			return rc;
+		blob_name_size = rc;
+	}
 
 	rc = tpm2_start_auth_session(chip);
 	if (rc)
-- 
2.47.3


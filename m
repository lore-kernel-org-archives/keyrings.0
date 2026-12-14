Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214681;
	b=Py9KkpuFTeg+sWWXvf6oLY9Q5Dq/b8x65MNjNckZKR8cHjKpYSnQtrKdlNFS1GV2fG0B
	 wtiQoLsmaEgoJnCy8uxgyjX92b/evXsV7xm/F+loqPBKSuufc6GUG/I9DGTPxIYBDBIcz
	 j5evLveya8/CAVS8bVu58J9ugR3vlRFOPDToC61shvpyWK5O3M4jpEQOrsQmFpwVRZGm5
	 z2MHbGYyGlekJ/ev1SaAmudPbdgkG8KC9+lHlKfXEl/GqPAC4ynRLcFNrQ2HIJfWZ/Upw
	 WN+GiKgUeUBaLH9rCi0ZbeFa0Hkq/mGcbEbfSBEIwqAaBaqMpRgxudjOtN2HIOgMvUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=15MmTx/Por2bLe3y/GiVMFBmv3y6O81PYA3UNLLJ4d0=;
	b=aL5FQdfiRX2V86HbpZSYu8M1uAuXtMyqOwfcHsJI4wTOQaJF13NFnzV+Zb5rjuBsta0k
	 IvbDB6dsBQJDVh/tFYHDUm5zJtDcuYw0GYHGk7angZkqWyMQdHj+N2n+NEHpssKn96uYC
	 ODiFlNwvhnUXmwi326HnN7NOv90QyKl/gDK41IRhEcZ4QFOv0dAu8qn5HTbXlslHSLBKd
	 mpl1UqucJBaMsetWc/3WAEknImfCGjvS0h9rdEEiUcmC6IPNIcmErfXcOhh16zmyh9d/y
	 cOHa3iRt38pR5mMkoZbokXxqJzyZM3ZmoyzWVwQ2BnkSczlc4uzUfNlLoRtMu4yB2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVs6DZcK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6947D60A2638;
	Mon, 14 Dec 2026 02:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVs6DZcK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 79D011F01566;
	Mon, 14 Dec 2026 02:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214681;
	bh=15MmTx/Por2bLe3y/GiVMFBmv3y6O81PYA3UNLLJ4d0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SVs6DZcKuC4AMbxdXBhpKO3lQKmPx1nCHGKr3U1IeeJGx8NjZ+DuFTmiz1DnjAlPu
	 9IpcgQ66xejIR+tpc219JuSdVbOCGZWjoTXSK1cG4rdab+uHmlOBaCSpdyurnXvwjB
	 sY0AiH9/o8+gJZurd5jm9AGVZV1ASQIeghtytBVes199OgdjH2PrjYKkyrc4wL6b+g
	 lkYPnPtHKk4gDnIhaK3ZtpzfMYhK5P2Ww0RDnSfVvaq38zw2Nt+horKGz+9QHesc95
	 IoCInzY6PCJjmymX3zvuvi1RMgTBcejY82AtNOWZQOjH59p9bFi74O+u/60AIEtOAn
	 Kw9i4WXv1IX6A==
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
Subject: [PATCH v2 23/32] tpm2-sessions: Use the object name algorithm for policy sessions
Date: Mon, 14 Dec 2026 04:14:10 +0200
Message-ID: <20261214021420.1799762-24-jarkko@kernel.org>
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

From: James Bottomley <James.Bottomley@HansenPartnership.com>

A policy session must use the name algorithm of the object it
authorizes. A fixed SHA-256 session cannot authorize a SHA-384 key.

Dispatch hash and HMAC operations through inline TCG helpers for the
four name algorithms supported by tpm2_read_public(). Size nonces and
the session key accordingly. Keep SHA-256 for ordinary HMAC sessions
and for KDFe, which follows the salting key's name algorithm.

Link: https://lore.kernel.org/r/405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com
Signed-off-by: James Bottomley <James.Bottomley@HansenPartnership.com>
Co-developed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-sessions.c | 213 +++++++++++++------------------
 include/linux/tpm.h              |   2 +-
 2 files changed, 87 insertions(+), 128 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 6c364f7eedd2..8d2158bf037a 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -99,13 +99,8 @@ struct tpm2_auth {
 	u32 session;
 	u16 hash_alg;
 	u16 digest_size;
-	/*
-	 * the size here is variable and set by the size of our_nonce
-	 * which must be between 16 and the name hash length. we set
-	 * the maximum sha256 size for the greatest protection
-	 */
-	u8 our_nonce[SHA256_DIGEST_SIZE];
-	u8 tpm_nonce[SHA256_DIGEST_SIZE];
+	u8 our_nonce[TPM2_MAX_DIGEST_SIZE];
+	u8 tpm_nonce[TPM2_MAX_DIGEST_SIZE];
 	/*
 	 * the salt is only used across the session command/response
 	 * after that it can be used as a scratch area
@@ -115,19 +110,9 @@ struct tpm2_auth {
 		/* scratch for key + IV */
 		u8 scratch[AES_KEY_BYTES + AES_BLOCK_SIZE];
 	};
-	/*
-	 * the session key and passphrase are the same size as the
-	 * name digest (sha256 again).  The session key is constant
-	 * for the use of the session and the passphrase can change
-	 * with every invocation.
-	 *
-	 * Note: these fields must be adjacent and in this order
-	 * because several HMAC/KDF schemes use the combination of the
-	 * session_key and passphrase.
-	 */
-	u8 session_key[SHA256_DIGEST_SIZE];
-	u8 passphrase[SHA256_DIGEST_SIZE];
-	int passphrase_len;
+	/* sessionValue = sessionKey (empty if unsalted) || authValue */
+	u8 session_value[2 * TPM2_MAX_DIGEST_SIZE];
+	u16 session_value_len;
 	struct aes_enckey aes_key;
 	/* saved session attributes: */
 	u8 attrs;
@@ -143,26 +128,14 @@ struct tpm2_auth {
 	u16 name_size_tbl[AUTH_MAX_NAMES];
 };
 
-/*
- * Name Size based on TPM algorithm (assumes no hash bigger than 255)
- */
 static int name_size(const u8 *name)
 {
-	u16 hash_alg = get_unaligned_be16(name);
-
-	switch (hash_alg) {
-	case TCG_ALG_SHA1:
-		return SHA1_DIGEST_SIZE + 2;
-	case TCG_ALG_SHA256:
-		return SHA256_DIGEST_SIZE + 2;
-	case TCG_ALG_SHA384:
-		return SHA384_DIGEST_SIZE + 2;
-	case TCG_ALG_SHA512:
-		return SHA512_DIGEST_SIZE + 2;
-	default:
-		pr_warn("tpm: unsupported name algorithm: 0x%04x\n", hash_alg);
+	u16 alg = get_unaligned_be16(name);
+	unsigned int size = tcg_hash_digestsize(alg);
+
+	if (!size)
 		return -EINVAL;
-	}
+	return sizeof(alg) + size;
 }
 
 /**
@@ -345,7 +318,7 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 				 u8 attributes, u8 *passphrase,
 				 int passphrase_len)
 {
-	u8 nonce[SHA256_DIGEST_SIZE];
+	u16 key_len;
 	struct tpm2_auth *auth;
 	u32 len;
 
@@ -366,9 +339,14 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 
 	auth = chip->auth;
 	auth->attrs = attributes;
-	auth->passphrase_len = passphrase_len;
+	key_len = auth->salted ? auth->digest_size : 0;
+	if (WARN_ON_ONCE((unsigned int)passphrase_len > TPM2_MAX_DIGEST_SIZE)) {
+		buf->flags |= TPM_BUF_INVALID;
+		return;
+	}
+	auth->session_value_len = key_len + passphrase_len;
 	if (passphrase_len)
-		memcpy(auth->passphrase, passphrase, passphrase_len);
+		memcpy(auth->session_value + key_len, passphrase, passphrase_len);
 
 	if (auth->session != tpm_buf_length(buf)) {
 		/* we're not the first session */
@@ -379,23 +357,20 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 		}
 
 		/* add our new session */
-		len += 9 + 2 * SHA256_DIGEST_SIZE;
+		len += 9 + 2 * auth->digest_size;
 		put_unaligned_be32(len, &buf->data[auth->session]);
 	} else {
-		tpm_buf_append_u32(buf, 9 + 2 * SHA256_DIGEST_SIZE);
+		tpm_buf_append_u32(buf, 9 + 2 * auth->digest_size);
 	}
 
-	/* random number for our nonce */
-	get_random_bytes(nonce, sizeof(nonce));
-	memcpy(auth->our_nonce, nonce, sizeof(nonce));
+	get_random_bytes(auth->our_nonce, auth->digest_size);
 	tpm_buf_append_u32(buf, auth->handle);
-	/* our new nonce */
-	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
-	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
+	tpm_buf_append_u16(buf, auth->digest_size);
+	tpm_buf_append(buf, auth->our_nonce, auth->digest_size);
 	tpm_buf_append_u8(buf, auth->attrs);
-	/* and put a placeholder for the hmac */
-	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
-	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
+	/* Reserve space for the HMAC. */
+	tpm_buf_append_u16(buf, auth->digest_size);
+	tpm_buf_append(buf, auth->our_nonce, auth->digest_size);
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
@@ -557,16 +532,18 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
 }
 #endif /* CONFIG_TCG_TPM2_HMAC */
 
-static void tpm2_auth_hmac_init(struct hmac_sha256_ctx *hctx,
-				const struct tpm2_auth *auth)
+static void tpm2_auth_hmac(const struct tpm2_auth *auth, const u8 *hash,
+			   const u8 *newer, const u8 *older, u8 attrs, u8 *out)
 {
-	if (auth->salted)
-		hmac_sha256_init_usingrawkey(hctx, auth->session_key,
-					     sizeof(auth->session_key) +
-					     auth->passphrase_len);
-	else
-		hmac_sha256_init_usingrawkey(hctx, auth->passphrase,
-					     auth->passphrase_len);
+	u16 alg = auth->hash_alg;
+	union tcg_hmac_ctx hctx;
+
+	tcg_hmac_init(alg, &hctx, auth->session_value, auth->session_value_len);
+	tcg_hmac_update(alg, &hctx, hash, auth->digest_size);
+	tcg_hmac_update(alg, &hctx, newer, auth->digest_size);
+	tcg_hmac_update(alg, &hctx, older, auth->digest_size);
+	tcg_hmac_update(alg, &hctx, &attrs, 1);
+	tcg_hmac_final(alg, &hctx, out);
 }
 
 /**
@@ -594,9 +571,8 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	off_t offset_s = TPM_HEADER_SIZE, offset_p;
 	u8 *hmac = NULL;
 	u32 attrs;
-	u8 cphash[SHA256_DIGEST_SIZE];
-	struct sha256_ctx sctx;
-	struct hmac_sha256_ctx hctx;
+	u8 cphash[TPM2_MAX_DIGEST_SIZE];
+	union tcg_hash_ctx sctx;
 	int ret;
 
 	if (!auth)
@@ -686,11 +662,9 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 		u16 len;
 
 		/* need key and IV */
-		tpm2_kdfa(auth, auth->session_key,
-			  SHA256_DIGEST_SIZE + auth->passphrase_len,
-			  "CFB", auth->our_nonce,
-			  auth->tpm_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
-			  auth->scratch);
+		tpm2_kdfa(auth, auth->session_value, auth->session_value_len,
+			  "CFB", auth->our_nonce, auth->tpm_nonce,
+			  sizeof(auth->scratch), auth->scratch);
 
 		if (!tpm_buf_read_u16(buf, &offset_p, &len)) {
 			ret = -EIO;
@@ -706,24 +680,17 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	}
 #endif
 
-	sha256_init(&sctx);
-	/* ordinal is already BE */
-	sha256_update(&sctx, (u8 *)&head->ordinal, sizeof(head->ordinal));
-	/* add the handle names */
+	tcg_hash_init(auth->hash_alg, &sctx);
+	tcg_hash_update(auth->hash_alg, &sctx, &head->ordinal, sizeof(head->ordinal));
 	for (i = 0; i < handles; i++)
-		sha256_update(&sctx, auth->name[i], auth->name_size_tbl[i]);
+		tcg_hash_update(auth->hash_alg, &sctx, auth->name[i],
+				auth->name_size_tbl[i]);
 	if (offset_s != tpm_buf_length(buf))
-		sha256_update(&sctx, &buf->data[offset_s],
-			      tpm_buf_length(buf) - offset_s);
-	sha256_final(&sctx, cphash);
-
-	/* now calculate the hmac */
-	tpm2_auth_hmac_init(&hctx, auth);
-	hmac_sha256_update(&hctx, cphash, sizeof(cphash));
-	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
-	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
-	hmac_sha256_update(&hctx, &auth->attrs, 1);
-	hmac_sha256_final(&hctx, hmac);
+		tcg_hash_update(auth->hash_alg, &sctx, &buf->data[offset_s],
+				tpm_buf_length(buf) - offset_s);
+	tcg_hash_final(auth->hash_alg, &sctx, cphash);
+	tpm2_auth_hmac(auth, cphash, auth->our_nonce, auth->tpm_nonce,
+		       auth->attrs, hmac);
 	return 0;
 
 err:
@@ -765,10 +732,9 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	struct tpm2_auth *auth = chip->auth;
 	off_t offset_s, offset_p;
-	u8 rphash[SHA256_DIGEST_SIZE];
+	u8 rphash[TPM2_MAX_DIGEST_SIZE];
 	u32 attrs, cc;
-	struct sha256_ctx sctx;
-	struct hmac_sha256_ctx hctx;
+	union tcg_hash_ctx sctx;
 	u16 tag = be16_to_cpu(head->tag);
 	u32 parm_len;
 	int i, handles;
@@ -825,7 +791,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 
 	if (offset_s + len > tpm_buf_length(buf))
 		goto out;
-	if (len != SHA256_DIGEST_SIZE)
+	if (len != auth->digest_size)
 		goto out;
 	memcpy(auth->tpm_nonce, &buf->data[offset_s], len);
 	offset_s += len;
@@ -837,30 +803,21 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 
 	if (offset_s + len != tpm_buf_length(buf))
 		goto out;
-	if (len != SHA256_DIGEST_SIZE)
+	if (len != auth->digest_size)
 		goto out;
 	/*
 	 * offset_s points to the HMAC. now calculate comparison, beginning
 	 * with rphash
 	 */
-	sha256_init(&sctx);
-	/* yes, I know this is now zero, but it's what the standard says */
-	sha256_update(&sctx, (u8 *)&head->return_code,
-		      sizeof(head->return_code));
-	/* ordinal is already BE */
-	sha256_update(&sctx, (u8 *)&auth->ordinal, sizeof(auth->ordinal));
-	sha256_update(&sctx, &buf->data[offset_p], parm_len);
-	sha256_final(&sctx, rphash);
-
-	/* now calculate the hmac */
-	tpm2_auth_hmac_init(&hctx, auth);
-	hmac_sha256_update(&hctx, rphash, sizeof(rphash));
-	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
-	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
-	hmac_sha256_update(&hctx, &session_attrs, 1);
-	/* we're done with the rphash, so put our idea of the hmac there */
-	hmac_sha256_final(&hctx, rphash);
-	if (crypto_memneq(rphash, &buf->data[offset_s], SHA256_DIGEST_SIZE)) {
+	tcg_hash_init(auth->hash_alg, &sctx);
+	tcg_hash_update(auth->hash_alg, &sctx, &head->return_code,
+			sizeof(head->return_code));
+	tcg_hash_update(auth->hash_alg, &sctx, &auth->ordinal, sizeof(auth->ordinal));
+	tcg_hash_update(auth->hash_alg, &sctx, &buf->data[offset_p], parm_len);
+	tcg_hash_final(auth->hash_alg, &sctx, rphash);
+	tpm2_auth_hmac(auth, rphash, auth->tpm_nonce, auth->our_nonce,
+		       session_attrs, rphash);
+	if (crypto_memneq(rphash, &buf->data[offset_s], auth->digest_size)) {
 		dev_err(&chip->dev, "TPM: HMAC check failed\n");
 		goto out;
 	}
@@ -870,11 +827,9 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 #ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
 		/* need key and IV */
-		tpm2_kdfa(auth, auth->session_key,
-			  SHA256_DIGEST_SIZE + auth->passphrase_len,
-			  "CFB", auth->tpm_nonce,
-			  auth->our_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
-			  auth->scratch);
+		tpm2_kdfa(auth, auth->session_value, auth->session_value_len,
+			  "CFB", auth->tpm_nonce, auth->our_nonce,
+			  sizeof(auth->scratch), auth->scratch);
 
 		if (!tpm_buf_read_u16(buf, &offset_p, &len) ||
 		    len > tpm_buf_length(buf) - offset_p) {
@@ -942,7 +897,7 @@ static int tpm2_parse_start_auth_session(struct tpm_chip *chip,
 		return -EIO;
 
 	if (!tpm_buf_read_u16(buf, &offset, &nonce_len) ||
-	    nonce_len != sizeof(auth->tpm_nonce) ||
+	    nonce_len != auth->digest_size ||
 	    offset + nonce_len != tpm_buf_length(buf)) {
 		tpm2_flush_context(chip, auth->handle);
 		return -EIO;
@@ -952,9 +907,8 @@ static int tpm2_parse_start_auth_session(struct tpm_chip *chip,
 #ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->salted)
 		tpm2_kdfa(auth, auth->salt, sizeof(auth->salt), "ATH",
-			  auth->tpm_nonce,
-			  auth->our_nonce, sizeof(auth->session_key),
-			  auth->session_key);
+			  auth->tpm_nonce, auth->our_nonce, auth->digest_size,
+			  auth->session_value);
 #endif
 
 	return 0;
@@ -1002,20 +956,24 @@ static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
 #endif /* CONFIG_TCG_TPM2_HMAC */
 
 static int tpm2_start_session(struct tpm_chip *chip, u8 type, bool track,
-			      u32 *handle)
+			      u16 hash_alg, u32 *handle)
 {
 	struct tpm_buf *buf __free(kfree) = NULL;
+	unsigned int size = tcg_hash_digestsize(hash_alg);
 	struct tpm2_auth *auth;
 	u32 null_key = TPM2_RH_NULL;
 	int rc;
 
+	if (!size)
+		return -EOPNOTSUPP;
+
 	auth = kzalloc_obj(*auth);
 	if (!auth)
 		return -ENOMEM;
 
 	auth->session = TPM_HEADER_SIZE;
-	auth->hash_alg = TCG_ALG_SHA256;
-	auth->digest_size = SHA256_DIGEST_SIZE;
+	auth->hash_alg = hash_alg;
+	auth->digest_size = size;
 	auth->salted = track && IS_ENABLED(CONFIG_TCG_TPM2_HMAC);
 	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
 	if (!buf) {
@@ -1035,9 +993,9 @@ static int tpm2_start_session(struct tpm_chip *chip, u8 type, bool track,
 	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
 	tpm_buf_append_u32(buf, null_key);
 	tpm_buf_append_u32(buf, TPM2_RH_NULL);
-	get_random_bytes(auth->our_nonce, sizeof(auth->our_nonce));
-	tpm_buf_append_u16(buf, sizeof(auth->our_nonce));
-	tpm_buf_append(buf, auth->our_nonce, sizeof(auth->our_nonce));
+	get_random_bytes(auth->our_nonce, size);
+	tpm_buf_append_u16(buf, size);
+	tpm_buf_append(buf, auth->our_nonce, size);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->salted) {
@@ -1059,7 +1017,7 @@ static int tpm2_start_session(struct tpm_chip *chip, u8 type, bool track,
 	} else {
 		tpm_buf_append_u16(buf, TCG_ALG_NULL);
 	}
-	tpm_buf_append_u16(buf, TCG_ALG_SHA256);
+	tpm_buf_append_u16(buf, hash_alg);
 
 	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, buf, 0, "StartAuthSession"));
 	if (auth->salted)
@@ -1093,14 +1051,15 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) || chip->auth)
 		return 0;
 
-	return tpm2_start_session(chip, TPM2_SE_HMAC, true, NULL);
+	return tpm2_start_session(chip, TPM2_SE_HMAC, true, TCG_ALG_SHA256, NULL);
 }
 EXPORT_SYMBOL(tpm2_start_auth_session);
 
 /**
- * tpm2_start_policy_session() - Start a SHA-256 policy session
+ * tpm2_start_policy_session() - Start a policy session
  * @chip: TPM chip
  * @auth_value: Track the session for PolicyAuthValue HMAC authorization
+ * @hash_alg: Name algorithm of the object to authorize
  * @handle: Returned policy session handle
  *
  * A tracked session replaces the chip's cached authorization session. It is
@@ -1111,12 +1070,12 @@ EXPORT_SYMBOL(tpm2_start_auth_session);
  * Return: 0 on success or a negative errno.
  */
 int tpm2_start_policy_session(struct tpm_chip *chip, bool auth_value,
-			      u32 *handle)
+			      u16 hash_alg, u32 *handle)
 {
 	if (auth_value)
 		tpm2_end_auth_session(chip);
 
-	return tpm2_start_session(chip, TPM2_SE_POLICY, auth_value, handle);
+	return tpm2_start_session(chip, TPM2_SE_POLICY, auth_value, hash_alg, handle);
 }
 EXPORT_SYMBOL_GPL(tpm2_start_policy_session);
 
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index f6869306cb6e..c27f94fc7fb1 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -307,7 +307,7 @@ void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
 
 int tpm2_start_auth_session(struct tpm_chip *chip);
 int tpm2_start_policy_session(struct tpm_chip *chip, bool auth_value,
-			      u32 *handle);
+			      u16 hash_alg, u32 *handle);
 int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
 int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 				int rc);
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214670;
	b=1HxrnOm4ykhhT7scYgDAi4QIAmERNgCgHLyqnA0a+XbuHrAJpwsPepFW1JfA1jI/siDE
	 V8ZdZNWzj8e4SDQx6LgOIHxSUs1Q8M/1TZeZoN4yKRWL1pbCAuFIHvkxPl+8JV5Kl8vQv
	 4MDPaxmqPO6YO4qPmsSUTu3jb2DPTgF3Z7zMLV5zDx7MJDw74367Ej8fli4h1VLCTokdo
	 n2QBDkG62zJp4h05tORgCXqk+KuUL33B8ofSIwjd7cM4nsSJFjLWbGK9iuG1LsVpzV3UI
	 P54shleFCtaMNUFnbWG2fF+S+INEX9rroPxAOsDEm2aHyLej8mrilJ4d11oU83LJ4hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SjvzXZbGJ5O5dCC0JeN/4eT7P+zwleBdsbFYYjbg2v8=;
	b=rfXzk74dpyqRVeiiZWSGrGrG4xl3Q4qWSgXrwF0UbyiClPD8M2wyZFPGKpRdx1tNV377
	 sg7z9dYYijNmStVX3TD/CLrJHrFzSyA2baBDT695Wgda3+Zq0f3DHlZ+dD+NFT4oj8rv8
	 R9DLBFtGnS2Ot8cdTH/xZ6UMgUYoz/I3jRWENq+Sb3UcQWWZweGE/Zbfv9se6UbjJeZ4w
	 AtlPqE5penlXBFc2U8mBpCGD7o2OmGMym+ATSI+bY0PsuQtJmH5zNIjo4pPfXuuFITKBS
	 RaCcb8qo5LnmmSejfjNQqNg+l0uFb+1NTQTGpaSiTch2YB9+J1sUE2BQgXTJjmYZjPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEWOnIFA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 16828606B415;
	Mon, 14 Dec 2026 02:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEWOnIFA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5479F1F01564;
	Mon, 14 Dec 2026 02:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214669;
	bh=SjvzXZbGJ5O5dCC0JeN/4eT7P+zwleBdsbFYYjbg2v8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VEWOnIFAQSG06V7czxhVMuiRaC96Wo89y3nl1/eSNoQxVhkCD/gqfkhaKRTt/S2Yz
	 9EunpfHHrje+C+S2u8WMUSeXDTrcDWN5FyrZAlkAGiswrMSrRx/bmeFhrzmv/CqQX+
	 3/xF5WiiWa8fTpC0JeXd7y4AZeLhYAAJORhyDRZtPdeV5ZVilKlLsyzISF3Q23JOn3
	 3KbgTrjctb6olSaCeJwuxrBSWE4rjl5oG36OBtfkfxnIwCDRt/1Eja6zSqFAu9EVLT
	 Y26dPk+A/fia2TI7HOEOsnE6SlrNqAS8nVTVc/XiiBfu5NwghXDU3nw+ClQhGHdVAd
	 e9LdIhPhN2Rbg==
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
Subject: [PATCH v2 20/32] tpm2-sessions: Decouple session HMACs from bus encryption
Date: Mon, 14 Dec 2026 04:14:07 +0200
Message-ID: <20261214021420.1799762-21-jarkko@kernel.org>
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

PolicyAuthValue requires HMAC authorization even on systems without
TPM bus protection. Build the name lookup and HMAC code independently
of CONFIG_TCG_TPM2_HMAC. Keep salting and parameter encryption behind
the option and skip unnecessary name lookups in trusted keys.

Use the session key only for salted sessions. Unsalted sessions use
the object authorization value alone.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/Kconfig                  |  2 +-
 drivers/char/tpm/tpm-chip.c               |  2 -
 drivers/char/tpm/tpm2-sessions.c          | 46 ++++++++++++-----------
 include/linux/tpm.h                       | 43 ++++-----------------
 security/keys/trusted-keys/trusted_tpm2.c | 17 ++++++---
 5 files changed, 43 insertions(+), 67 deletions(-)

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
index 3406c34fcce1..ffd3668d3496 100644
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
@@ -230,7 +230,6 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	return name_size_alg;
 }
 EXPORT_SYMBOL_GPL(tpm2_read_public);
-#endif /* CONFIG_TCG_TPM2_HMAC */
 
 /**
  * tpm_buf_append_name() - Append a handle and store TPM name
@@ -251,18 +250,15 @@ EXPORT_SYMBOL_GPL(tpm2_read_public);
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
@@ -284,14 +280,11 @@ int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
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
 
@@ -350,18 +343,15 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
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
 
@@ -404,7 +394,6 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 	/* and put a placeholder for the hmac */
 	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
 	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
-#endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
@@ -564,6 +553,19 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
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
@@ -595,10 +597,8 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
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
@@ -679,6 +679,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	}
 
 	/* encrypt before HMAC */
+#ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_DECRYPT) {
 		u16 len;
 
@@ -700,6 +701,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 		/* reset p to beginning of parameters for HMAC */
 		offset_p -= 2;
 	}
+#endif
 
 	sha256_init(&sctx);
 	/* ordinal is already BE */
@@ -713,9 +715,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	sha256_final(&sctx, cphash);
 
 	/* now calculate the hmac */
-	hmac_sha256_init_usingrawkey(&hctx, auth->session_key,
-				     sizeof(auth->session_key) +
-					     auth->passphrase_len);
+	tpm2_auth_hmac_init(&hctx, auth);
 	hmac_sha256_update(&hctx, cphash, sizeof(cphash));
 	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
 	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
@@ -850,9 +850,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	sha256_final(&sctx, rphash);
 
 	/* now calculate the hmac */
-	hmac_sha256_init_usingrawkey(&hctx, auth->session_key,
-				     sizeof(auth->session_key) +
-					     auth->passphrase_len);
+	tpm2_auth_hmac_init(&hctx, auth);
 	hmac_sha256_update(&hctx, rphash, sizeof(rphash));
 	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
 	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
@@ -866,6 +864,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	rc = 0;
 
 	/* now do response decryption */
+#ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
 		/* need key and IV */
 		tpm2_KDFa(auth->session_key, SHA256_DIGEST_SIZE
@@ -883,6 +882,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 			       &buf->data[offset_p], len,
 			       auth->scratch + AES_KEY_BYTES);
 	}
+#endif
 
  out:
 	if ((auth->attrs & TPM2_SA_CONTINUE_SESSION) == 0) {
@@ -924,6 +924,7 @@ void tpm2_end_auth_session(struct tpm_chip *chip)
 }
 EXPORT_SYMBOL(tpm2_end_auth_session);
 
+#ifdef CONFIG_TCG_TPM2_HMAC
 static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 					 struct tpm_buf *buf)
 {
@@ -1027,6 +1028,7 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	}
 
 	auth->session = TPM_HEADER_SIZE;
+	auth->salted = true;
 
 	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
 	if (!buf) {
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 2230ff848561..a333a89f854f 100644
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
@@ -310,43 +306,18 @@ void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
 			 u8 *passphrase, int passphraselen);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
-
 int tpm2_start_auth_session(struct tpm_chip *chip);
-int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
-int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
-				int rc);
-void tpm2_end_auth_session(struct tpm_chip *chip);
-int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
 #else
-#include <linux/unaligned.h>
-
 static inline int tpm2_start_auth_session(struct tpm_chip *chip)
 {
 	return 0;
 }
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
+#endif
 
-static inline int tpm2_read_public(struct tpm_chip *chip, u32 handle,
-				   void *name)
-{
-	put_unaligned_be32(handle, name);
-	return sizeof(u32);
-}
-#endif	/* CONFIG_TCG_TPM2_HMAC */
+int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
+int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
+				int rc);
+void tpm2_end_auth_session(struct tpm_chip *chip);
+int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
 
 #endif
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 69d31be1a71b..fc0ef9965a0d 100644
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


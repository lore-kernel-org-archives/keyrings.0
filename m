Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214677;
	b=Shdlbw3UV+zALlxwc+GyxOe7qBUysiQAmrdoCaVM6UgnhMPuBRG94hJWz9x52BUQaO3H
	 RKnv8YpzZXM+qjc1tkv5TUIZCuVfoBeHaRGtQAyMf19/vUUca/1ikfgqtyN0xCzQBxFiO
	 V2vazzIMsr+2wEOeQvZFXe0Kif4vHo0jPOZzj/lUsHbvOWZFBQGXCEHVZ6Z1V3EJT+jD7
	 56huZR+Z07w6NIc2tjmR1aQNtAGGfSOEChhtmceh2VdIB3vN3RlPZl4JuepBOIWm4VF6f
	 2Rd1/iNiEmBgZUagKy1/GBfk2UDNSptsqir7AQ+tT2i2Se6UNUqC0T+aEEt+fS4nByw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F66GwPAZo4kuQmH7YO5vGlL90JLdynO5TGTERwkFCho=;
	b=4sByr8HMHFJpbJEOVCzBymbgZQfot7ml5ARtetXy30PlFA+NhlNy89L4HEDra5R6PgKM
	 dejUQoar9QTcxba4rUKjFmb0PL+uLuag+itQp+BiuxfnMDStIXZ8+jnnW2lQFj6GN+UzN
	 JBVEj1eAA4MO+ltkEjKQMbFiua2+8+OlavALQqIoHWiralg6kQsJXctP4pJG2iVdHjc/6
	 oPu8vglwiWWDakRPNLOnWHXRri8k+9G5rGuIXTsLj9S4Ej++ffeGDJ9wexE68NJfheN5E
	 kFjKKTIxaYtGTY4L7jWvuiHliJbxzC7Lfl+3tt696Bp+UOwRCzy0cja50hCZ6/Fmlhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCaP4VVD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 873D4606C32A;
	Mon, 14 Dec 2026 02:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCaP4VVD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A73CC1F01805;
	Mon, 14 Dec 2026 02:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214677;
	bh=F66GwPAZo4kuQmH7YO5vGlL90JLdynO5TGTERwkFCho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VCaP4VVDfKu3zFqKzgrLX6eYH1JhKy3uR2CD3PJsWpwmGb19YpSHQkixf6OxX2aaL
	 mS99+ZJ3Hf3Fbjy6+wYxaIwmsI2ceYKlFsLt3+KZCPjCXecGNhy8KUh5//RWzifluM
	 CVZmTweb+pT5jR7pDH7rRnvJ2yaIF4iMpY5yZRR3HuIAaTsZA8HvjXY/KQxgsw2jkd
	 T9kffTWMyT4WbxSncVJpAx3c66ijvzrkyCwRgT8efKObSrGEus5pzFyjUFBBKC4WBW
	 rwsz+lY/OyylMpTm7sZ2Xxx+a4FXlE5waTcA9KKLLM/dnbdsmWeeUtfJZ6+X6UjnuR
	 QEur5NQ1hKtDA==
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
Subject: [PATCH v2 22/32] tpm2-sessions: Handle partial output blocks in tpm2_kdfa()
Date: Mon, 14 Dec 2026 04:14:09 +0200
Message-ID: <20261214021420.1799762-23-jarkko@kernel.org>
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

AES-CFB needs 32 bytes of key and IV material even when the session
hash produces 20, 48 or 64 bytes. Writing full digests to the output
only works when its length is a multiple of the digest size.

Use the session hash in tpm2_kdfa() and derive one block at a time as in
TpmHash::kdfa_into(). Copy only the remaining bytes of the last block
and erase the temporary buffer. Keep SHA-256 as the session hash for
now.

Link: https://lore.kernel.org/r/405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com
Link: https://github.com/jarkkojs/tpm2-library/blob/663d01da970c/crates/crypto/src/hash.rs
Signed-off-by: James Bottomley <James.Bottomley@HansenPartnership.com>
Co-developed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/Kconfig         |  2 +
 drivers/char/tpm/tpm2-sessions.c | 65 ++++++++++++++++++--------------
 2 files changed, 38 insertions(+), 29 deletions(-)

diff --git a/drivers/char/tpm/Kconfig b/drivers/char/tpm/Kconfig
index b2f35c76c6b4..daa436657761 100644
--- a/drivers/char/tpm/Kconfig
+++ b/drivers/char/tpm/Kconfig
@@ -9,7 +9,9 @@ menuconfig TCG_TPM
 	imply SECURITYFS
 	select CRYPTO
 	select CRYPTO_HASH_INFO
+	select CRYPTO_LIB_SHA1
 	select CRYPTO_LIB_SHA256
+	select CRYPTO_LIB_SHA512
 	select CRYPTO_LIB_UTILS
 	help
 	  If you have a TPM security chip in your system, which
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index ba245efa1565..6c364f7eedd2 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -66,10 +66,10 @@
 #include "tpm.h"
 #include <linux/random.h>
 #include <linux/scatterlist.h>
+#include <linux/tcg_hash.h>
 #include <linux/unaligned.h>
 #include <crypto/kpp.h>
 #include <crypto/ecdh.h>
-#include <crypto/sha2.h>
 #include <crypto/utils.h>
 
 /* maximum number of names the TPM must remember for authorization */
@@ -97,6 +97,8 @@ struct tpm2_auth {
 	 * must be less than or equal to 5.
 	 */
 	u32 session;
+	u16 hash_alg;
+	u16 digest_size;
 	/*
 	 * the size here is variable and set by the size of our_nonce
 	 * which must be between 16 and the name hash length. we set
@@ -399,32 +401,32 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 
-/*
- * assume hash sha256 and nonces u, v of size SHA256_DIGEST_SIZE but
- * otherwise standard KDFa.  Note output is in bytes not bits.
- */
-static void tpm2_kdfa(u8 *key, u32 key_len, const char *label, u8 *u,
-		      u8 *v, u32 bytes, u8 *out)
+/* Both contexts are session nonces. The requested length is in bytes. */
+static void tpm2_kdfa(const struct tpm2_auth *auth, const u8 *key, u32 key_len,
+		      const char *label, const u8 *u, const u8 *v,
+		      u32 bytes, u8 *out)
 {
-	u32 counter = 1;
 	const __be32 bits = cpu_to_be32(bytes * 8);
-
-	while (bytes > 0) {
-		struct hmac_sha256_ctx hctx;
-		__be32 c = cpu_to_be32(counter);
-
-		hmac_sha256_init_usingrawkey(&hctx, key, key_len);
-		hmac_sha256_update(&hctx, (u8 *)&c, sizeof(c));
-		hmac_sha256_update(&hctx, label, strlen(label) + 1);
-		hmac_sha256_update(&hctx, u, SHA256_DIGEST_SIZE);
-		hmac_sha256_update(&hctx, v, SHA256_DIGEST_SIZE);
-		hmac_sha256_update(&hctx, (u8 *)&bits, sizeof(bits));
-		hmac_sha256_final(&hctx, out);
-
-		bytes -= SHA256_DIGEST_SIZE;
-		counter++;
-		out += SHA256_DIGEST_SIZE;
+	u16 alg = auth->hash_alg;
+	u8 block[TPM2_MAX_DIGEST_SIZE];
+	u32 counter = 1, offset = 0;
+
+	while (offset < bytes) {
+		u32 len = min_t(u32, bytes - offset, auth->digest_size);
+		__be32 c = cpu_to_be32(counter++);
+		union tcg_hmac_ctx hctx;
+
+		tcg_hmac_init(alg, &hctx, key, key_len);
+		tcg_hmac_update(alg, &hctx, &c, sizeof(c));
+		tcg_hmac_update(alg, &hctx, label, strlen(label) + 1);
+		tcg_hmac_update(alg, &hctx, u, auth->digest_size);
+		tcg_hmac_update(alg, &hctx, v, auth->digest_size);
+		tcg_hmac_update(alg, &hctx, &bits, sizeof(bits));
+		tcg_hmac_final(alg, &hctx, block);
+		memcpy(out + offset, block, len);
+		offset += len;
 	}
+	memzero_explicit(block, sizeof(block));
 }
 
 /*
@@ -684,8 +686,9 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 		u16 len;
 
 		/* need key and IV */
-		tpm2_kdfa(auth->session_key, SHA256_DIGEST_SIZE
-			  + auth->passphrase_len, "CFB", auth->our_nonce,
+		tpm2_kdfa(auth, auth->session_key,
+			  SHA256_DIGEST_SIZE + auth->passphrase_len,
+			  "CFB", auth->our_nonce,
 			  auth->tpm_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
 			  auth->scratch);
 
@@ -867,8 +870,9 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 #ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
 		/* need key and IV */
-		tpm2_kdfa(auth->session_key, SHA256_DIGEST_SIZE
-			  + auth->passphrase_len, "CFB", auth->tpm_nonce,
+		tpm2_kdfa(auth, auth->session_key,
+			  SHA256_DIGEST_SIZE + auth->passphrase_len,
+			  "CFB", auth->tpm_nonce,
 			  auth->our_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
 			  auth->scratch);
 
@@ -947,7 +951,8 @@ static int tpm2_parse_start_auth_session(struct tpm_chip *chip,
 	memcpy(auth->tpm_nonce, &buf->data[offset], nonce_len);
 #ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->salted)
-		tpm2_kdfa(auth->salt, sizeof(auth->salt), "ATH", auth->tpm_nonce,
+		tpm2_kdfa(auth, auth->salt, sizeof(auth->salt), "ATH",
+			  auth->tpm_nonce,
 			  auth->our_nonce, sizeof(auth->session_key),
 			  auth->session_key);
 #endif
@@ -1009,6 +1014,8 @@ static int tpm2_start_session(struct tpm_chip *chip, u8 type, bool track,
 		return -ENOMEM;
 
 	auth->session = TPM_HEADER_SIZE;
+	auth->hash_alg = TCG_ALG_SHA256;
+	auth->digest_size = SHA256_DIGEST_SIZE;
 	auth->salted = track && IS_ENABLED(CONFIG_TCG_TPM2_HMAC);
 	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
 	if (!buf) {
-- 
2.47.3


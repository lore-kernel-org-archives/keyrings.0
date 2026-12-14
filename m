Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214608;
	b=j3BW9f1M9wrflOw/WQCvs4rPjWEfXaD4bGq5KEFUV8PyIgrxJBPTS1cjuxU9Wf0D3vQr
	 106cIHfG1uv1Dj1/ZVS+/z5TYn4pngVIaEFsa32VSBaeXE5IW/KvUcMwEsypzRQ4IV2+7
	 LuFuQSWBjegHQx69UaGrMEyihaJIdyDTw15ddeupQViwMFOYiFfmSbH6c+ZowhpJyqOvD
	 Sln8zchOsLJvuci/X6vQB9wDr8VChmPicaA429M4BUVR5oWmk4uwhzN7H4H53KJIhO9Lm
	 l9iVFj725v9QuxCAHdqZXOjBm+amgElsnI7r8FxaWYlj/EGt741v6E1R5UCRt4ZIjgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ojo07BHkt6U8XawRw3J79pobrc7i185ZM56lkUZ4b2Q=;
	b=Bb91yffz2uaSD2ikIUEJDnAQVrnpvpV0E70qy1r7rxfJ3uf78zZPJZ0BFuZsrdrSTVAK
	 VNmFleom2Q+X8L8A+PmyQB7oD9B94aokdlrhSDT55idXhoGe8ho9vbrRePFlldZWS6QBm
	 KQZCxQVFAzMeYUUHlNcX2buNGM4w+boIz5s/jQoTxSQsCj44/f0J2jHhPBZTCm83gAnCJ
	 12MuvSJjnW/g6HBBQ5jw9BMMRXLhMeHFR7i4rbL4614o2cHN03jyRZ39qUKk2wvMp4NGs
	 lEuZXSw55+UMqsWw0ON6jR4FSOJ89bb3McWdFTgQTgyg6V+8Ez1rvaiHuXOyPZARriw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hc0xGHec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C768A606A336;
	Mon, 14 Dec 2026 02:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hc0xGHec
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DD5D01F01563;
	Mon, 14 Dec 2026 02:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214608;
	bh=Ojo07BHkt6U8XawRw3J79pobrc7i185ZM56lkUZ4b2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hc0xGHecuFDK4t8Eq+83N08Mzbf6/QNhM7nIMPfvliM2iCl7OxGLMVMgaEKuAriZK
	 wyFRfsmRlhsp9fWXWI3hzKzA1QdBGyfC214QmaWgaarMsHbabM6sGkQqvIyIK79dQS
	 ZN8mgACGNsXoXz101bROWXPkpzP8wOS4jjydiaor/Nd8OJ+MrKuURJGJkmcrgEfeQP
	 KVn7o9W1zap5EzUcYXj49hUqFEjvl5No2zJXDFugekGYmgTm3pDPNduO84UgBo6wRD
	 zBQVGPwXiW///KOQRJbgu7Kv8tE0Wm5q1LOFQ0Q9xEqXgPsSaw/OHKyvQQue0eVLKH
	 CEgV1C2qeDLBg==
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
	Shuah Khan <skhan@linuxfoundation.org>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH v2 04/32] tpm: Use a static template in tpm2_create_primary()
Date: Mon, 14 Dec 2026 04:13:51 +0200
Message-ID: <20261214021420.1799762-5-jarkko@kernel.org>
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

The ECC template used by tpm2_create_primary() is known at compilation
time. Store the template in a packed big-endian structure and append it
directly to the command buffer.

Cc: linux-integrity@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-sessions.c | 92 +++++++++++++-------------------
 1 file changed, 38 insertions(+), 54 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 5ab0c900a547..51936aa81b5c 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1281,7 +1281,43 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 			       u32 *handle, u8 *name)
 {
-	struct tpm_buf *template __free(kfree) = NULL;
+	/*
+	 * User space must be able to recreate and certify the NULL primary.
+	 * Follow TCG TPM v2.0 Provisioning Guidance for the SRK ECC key H
+	 * template (H has zero size unique points).
+	 */
+	static const struct {
+		__be16 size;
+		__be16 object_type;
+		__be16 name_alg;
+		__be32 object_attributes;
+		__be16 auth_policy_size;
+		struct {
+			struct {
+				__be16 algorithm;
+				__be16 key_bits;
+				__be16 mode;
+			} symmetric;
+			__be16 scheme;
+			__be16 curve_id;
+			__be16 kdf;
+		} parameters;
+		struct {
+			__be16 x_size;
+			__be16 y_size;
+		} unique;
+	} __packed template = {
+		.size = cpu_to_be16(sizeof(template) - sizeof(template.size)),
+		.object_type = cpu_to_be16(TCG_ALG_ECC),
+		.name_alg = cpu_to_be16(TCG_ALG_SHA256),
+		.object_attributes = cpu_to_be32(TPM2_OA_NULL_KEY),
+		.parameters.symmetric.algorithm = cpu_to_be16(TCG_ALG_AES),
+		.parameters.symmetric.key_bits = cpu_to_be16(AES_KEY_BITS),
+		.parameters.symmetric.mode = cpu_to_be16(TCG_ALG_CFB),
+		.parameters.scheme = cpu_to_be16(TCG_ALG_NULL),
+		.parameters.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
+		.parameters.kdf = cpu_to_be16(TCG_ALG_NULL),
+	};
 	struct tpm_buf *buf __free(kfree) = NULL;
 	int rc;
 
@@ -1289,60 +1325,8 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 	if (!buf)
 		return -ENOMEM;
 
-	template = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!template)
-		return -ENOMEM;
-
 	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
-	tpm_buf_init_sized(template, TPM_BUFSIZE);
-
-	/*
-	 * create the template.  Note: in order for userspace to
-	 * verify the security of the system, it will have to create
-	 * and certify this NULL primary, meaning all the template
-	 * parameters will have to be identical, so conform exactly to
-	 * the TCG TPM v2.0 Provisioning Guidance for the SRK ECC
-	 * key H template (H has zero size unique points)
-	 */
-
-	/* key type */
-	tpm_buf_append_u16(template, TCG_ALG_ECC);
-
-	/* name algorithm */
-	tpm_buf_append_u16(template, TCG_ALG_SHA256);
-
-	/* object properties */
-	tpm_buf_append_u32(template, TPM2_OA_NULL_KEY);
-
-	/* sauth policy (empty) */
-	tpm_buf_append_u16(template, 0);
-
-	/* BEGIN parameters: key specific; for ECC*/
-
-	/* symmetric algorithm */
-	tpm_buf_append_u16(template, TCG_ALG_AES);
-
-	/* bits for symmetric algorithm */
-	tpm_buf_append_u16(template, AES_KEY_BITS);
-
-	/* algorithm mode (must be CFB) */
-	tpm_buf_append_u16(template, TCG_ALG_CFB);
-
-	/* scheme (NULL means any scheme) */
-	tpm_buf_append_u16(template, TCG_ALG_NULL);
-
-	/* ECC Curve ID */
-	tpm_buf_append_u16(template, TPM2_ECC_NIST_P256);
-
-	/* KDF Scheme */
-	tpm_buf_append_u16(template, TCG_ALG_NULL);
-
-	/* unique: key specific; for ECC it is two zero size points */
-	tpm_buf_append_u16(template, 0);
-	tpm_buf_append_u16(template, 0);
-
-	/* END parameters */
 
 	/* primary handle */
 	tpm_buf_append_u32(buf, hierarchy);
@@ -1358,7 +1342,7 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 	tpm_buf_append_u16(buf, 0);
 
 	/* the public template */
-	tpm_buf_append(buf, template->data, template->length);
+	tpm_buf_append(buf, (const u8 *)&template, sizeof(template));
 
 	/* outside info (empty) */
 	tpm_buf_append_u16(buf, 0);
-- 
2.47.3


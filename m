Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137479;
	b=qYyclH2AM62jvubXTerKlRYOsnfL2CGe35trHIluJUIFPB5hUjDT0oqcz2nz7f6iXpVm
	 upZKWBnjOvUNtrw37N4QR1pfJ3Ig+HgSCmO5VgOgyvUdbAbIVJCoDqeMmRzDqpFcVrW0O
	 7x5lIsCR5uQC9dmwUrHsbpJq/P3/4WHfKBtZcwgWYuaHdngOMtFN+xG0rl9eFYqFIA/O9
	 SaSjjFsMrH7V5TTp8rxRsbSW3mUMpd8L0cDlRMipPnfmypfpbXj++Ncmvq9VW983KIona
	 BKJZCno/y/awOL1PXMGW5sawhFpfgUNa5y53CUbd9GbtUKrYWY398+jNJNr250AAz1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r2JBh2n7JTG6FoVZzIEUPcdoZHaUXKA2Ra01SDqqxL0=;
	b=Ah9OjHzP/+F+yfSEv3JTbLINvIT2H36DOOSt2WKioDMmRO1+YGlINxWwSuS54gh4xLPq
	 JeRmQApvAwAWoF81N/FcJBR+mTFdbLRffNefRFs6O9Ls9A6uKCzoFvfWxXx7UkwpRrVj0
	 iKxQC4Fe93GaXUpAb7GWKTAV50Y7aLRSFQlEsrEC9ulzB1p7vhzByLUuJNwj8VBBvFF0g
	 L+rASNur8zcIx8mkAufPn8DrhdorX1K6uGvjhrWCrEN+wByVxyiXYqH4i1L8+8dI5wCZb
	 HA40YmZrO6wKcJAZUUQchBDF3X9sD3gXHNlA/Xg/hD/ycmZK1NSZ4I2beRXqLi9mtCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiXayqsS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4DFA7606A31D;
	Sun, 13 Dec 2026 04:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiXayqsS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 543B11F00936;
	Sun, 13 Dec 2026 04:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137478;
	bh=r2JBh2n7JTG6FoVZzIEUPcdoZHaUXKA2Ra01SDqqxL0=;
	h=From:To:Cc:Subject:Date;
	b=YiXayqsSnAJgGkVsAbWLJyxqWdPbYVOYrcxjn5jdaC+j9qJSist2CsNFicwzkEx9s
	 EQpZK3jPCSkdCG8Iuhnrg0kHbEjt7dRTWkf6mVGCdNyKBpyPrbYI3/+H0sbPSPaJSf
	 8BZH/puePLkEDJZ20Tk7MOGCHM5cbnxhsatEJXCriICwDeTTKA8J/vWP3oyTYJCsY7
	 BO8zkJaqgeeJkjNR7CsI59SbXglytBhUK5X4X9MC2Ygy0Dcx2cLajVAXXOQAYyPlqe
	 ZaHr5mJ3IT+QBQqirdQr108Ilb7Orj3q/KxQj8yow8blFwdVUO5jyjySjmHGb/Px0U
	 PDca2KkYNadGQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-integrity@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH] tpm: Use a static template in tpm2_create_primary()
Date: Sun, 13 Dec 2026 06:48:30 +0200
Message-ID: <20261213044830.545541-1-jarkko@kernel.org>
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

The ECC template used by tpm2_create_primary() is known at compilation
time. Store the template in a packed big-endian structure and append it
directly to the command buffer.

Cc: linux-integrity@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
A low-hanging fruit starting point to do something useful here.
 drivers/char/tpm/tpm2-sessions.c | 86 ++++++++++++--------------------
 1 file changed, 32 insertions(+), 54 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 9608e545602c..d57f34d817b5 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1287,7 +1287,37 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
+		__be16 type;
+		__be16 name_alg;
+		__be32 object_attributes;
+		__be16 auth_policy_size;
+		__be16 symmetric_alg;
+		__be16 key_bits;
+		__be16 mode;
+		__be16 scheme;
+		__be16 curve_id;
+		__be16 kdf;
+		__be16 x_size;
+		__be16 y_size;
+	} __packed template = {
+		.size = cpu_to_be16(sizeof(template) - sizeof(template.size)),
+		.type = cpu_to_be16(TPM_ALG_ECC),
+		.name_alg = cpu_to_be16(TPM_ALG_SHA256),
+		.object_attributes = cpu_to_be32(TPM2_OA_NULL_KEY),
+		.symmetric_alg = cpu_to_be16(TPM_ALG_AES),
+		.key_bits = cpu_to_be16(AES_KEY_BITS),
+		.mode = cpu_to_be16(TPM_ALG_CFB),
+		.scheme = cpu_to_be16(TPM_ALG_NULL),
+		.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
+		.kdf = cpu_to_be16(TPM_ALG_NULL),
+	};
 	struct tpm_buf *buf __free(kfree) = NULL;
 	int rc;

@@ -1295,60 +1325,8 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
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
-	tpm_buf_append_u16(template, TPM_ALG_ECC);
-
-	/* name algorithm */
-	tpm_buf_append_u16(template, TPM_ALG_SHA256);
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
-	tpm_buf_append_u16(template, TPM_ALG_AES);
-
-	/* bits for symmetric algorithm */
-	tpm_buf_append_u16(template, AES_KEY_BITS);
-
-	/* algorithm mode (must be CFB) */
-	tpm_buf_append_u16(template, TPM_ALG_CFB);
-
-	/* scheme (NULL means any scheme) */
-	tpm_buf_append_u16(template, TPM_ALG_NULL);
-
-	/* ECC Curve ID */
-	tpm_buf_append_u16(template, TPM2_ECC_NIST_P256);
-
-	/* KDF Scheme */
-	tpm_buf_append_u16(template, TPM_ALG_NULL);
-
-	/* unique: key specific; for ECC it is two zero size points */
-	tpm_buf_append_u16(template, 0);
-	tpm_buf_append_u16(template, 0);
-
-	/* END parameters */

 	/* primary handle */
 	tpm_buf_append_u32(buf, hierarchy);
@@ -1364,7 +1342,7 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 	tpm_buf_append_u16(buf, 0);

 	/* the public template */
-	tpm_buf_append(buf, template->data, template->length);
+	tpm_buf_append(buf, (const u8 *)&template, sizeof(template));

 	/* outside info (empty) */
 	tpm_buf_append_u16(buf, 0);

base-commit: 487cdc4a425e6115d9c74412341a173c63f6375b
--
2.47.3


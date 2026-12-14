Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214597;
	b=q2tsLjBS5ktcdBcq7aHOIwSGC/95kAaoadkXg19meh2iqdL2jhM78f+9UKE61OHz9pT0
	 NjX6coF89vDwvoYGtk3gpNPvpMyQtTKxItkhcTf4+rhEzI1QSUsb9uVsf04g+gmrmLcXF
	 jg+GRu3qeBFxPJ0fbwnQa/+bd1r3nFrQsDEcNIwzBl+QKJNzzkHnEgxf7n3MI9D+4uGMB
	 C39JnND3pxlLAsCt7lawBJ8M6x1y7o+LAuVh4xVGycBF34Fh2MWgI2328sY+IXYqVGSr2
	 WBWiLnt6dP/uhAhJ6UDZYUbgWPSCrtECgnyN6Bn7ofApsMLzfIXMjEAoPIlNnDrd7Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NXPfET2eluUS1gycw9/ZuPdoD7He3QSJZn9M3AkC1gc=;
	b=unJP+UvyoXD5SvUfmjC/w/oGY1hWsyomj9K0JReUJGSRnDMBpIAfqlJgJeBxOpW5VT7M
	 CE4PSnuwENfxdxoXF6jeGGMK+beW0GrfIlzeKPiP3IF5R/p2AILQparLcPDJBCvXbJajt
	 rMtTbqa2RavlG0Ck/Zfw57X07ECGmCwdOFj7HXjQMbnpDQUkmC+T7pMyq00gPdFB4HevF
	 M0g+qaD/8yUuYg+5V5WiYfZIPgihsZ49lXJqNyhoAhn1YKZrm7ysTVE4TkQdGHsquRw7w
	 Vlj3kp60VGjggt3w9XGB8U02VrY42pmNlL1KOdQxviQPDP6GXPQGF0kd2pmh05rgWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFJ7AQcs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5145E606A32F;
	Mon, 14 Dec 2026 02:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFJ7AQcs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4D0281F0156E;
	Mon, 14 Dec 2026 02:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214596;
	bh=NXPfET2eluUS1gycw9/ZuPdoD7He3QSJZn9M3AkC1gc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BFJ7AQcsB3kopnw+Iab1S4EvA6VVlJa2BLXNdFKQZXgtNn2RrvIbymwq9yJrVGI0s
	 gsTgJeWIcJhObrPKF85zBlekWHGSUvgEVH/tBArq501WxXZMs33mfMN3CC3WNo9ghH
	 WQ1uwLGCfMnmNrZnaKRiGCoJxUbxUl+vdAb2H7faaZllL95jZJoRUKBw9fp8nJrVUe
	 7XAuItTGyXydaDRCrGs9qnljh/spG8pvM8y5W8t6ybAiNoAB9ihaY22cGoSOu6XHyP
	 5O+orqSFENfDkVzdnTY/y8WMuFkAb306vFDwag8ID1QA/gXDAdwhwdyCEuZQSQ2s/X
	 LNYTzQcE7QAeA==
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
Subject: [PATCH v2 01/32] tcg: Move algorithm identifiers to linux/tcg.h
Date: Mon, 14 Dec 2026 04:13:48 +0200
Message-ID: <20261214021420.1799762-2-jarkko@kernel.org>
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

The TCG Algorithm Registry assigns identifiers used by both TPM commands
and measured boot. Users of these identifiers should not have to include
the TPM command definitions.

Move the assigned values to a standalone header and use the TCG_ALG_
prefix from Table 2 of the registry. Keep the TPM-specific error value
and PCR bank limit in <linux/tpm_command.h>.

Link: https://www.trustedcomputinggroup.org/resources/documents/tcg-algorithm-registry
Link: https://lore.kernel.org/r/20261211203945.GL2497031@ziepe.ca
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS                               |  1 +
 drivers/char/tpm/tpm-sysfs.c              | 24 +++++++-------
 drivers/char/tpm/tpm1-cmd.c               |  2 +-
 drivers/char/tpm/tpm2-cmd.c               | 10 +++---
 drivers/char/tpm/tpm2-sessions.c          | 40 +++++++++++------------
 include/linux/tcg.h                       | 21 ++++++++++++
 include/linux/tpm_command.h               | 21 ++----------
 security/integrity/ima/ima_crypto.c       |  4 +--
 security/keys/trusted-keys/trusted_tpm2.c |  4 +--
 9 files changed, 66 insertions(+), 61 deletions(-)
 create mode 100644 include/linux/tcg.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..ea23d3e5db2b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28397,6 +28397,7 @@ Q:	https://patchwork.kernel.org/project/linux-integrity/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
 F:	Documentation/devicetree/bindings/tpm/
 F:	drivers/char/tpm/
+F:	include/linux/tcg.h
 F:	include/linux/tpm*.h
 F:	include/uapi/linux/vtpm_proxy.h
 F:	tools/testing/selftests/tpm2/
diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index d915307ae833..91aa989fafae 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -489,11 +489,11 @@ static ssize_t pcr_value_show(struct device *dev,
  * pcr-<hash>, so it must not clash with any other names already
  * in the sysfs directory.
  */
-PCR_ATTR_BUILD(TPM_ALG_SHA1, sha1);
-PCR_ATTR_BUILD(TPM_ALG_SHA256, sha256);
-PCR_ATTR_BUILD(TPM_ALG_SHA384, sha384);
-PCR_ATTR_BUILD(TPM_ALG_SHA512, sha512);
-PCR_ATTR_BUILD(TPM_ALG_SM3_256, sm3);
+PCR_ATTR_BUILD(TCG_ALG_SHA1, sha1);
+PCR_ATTR_BUILD(TCG_ALG_SHA256, sha256);
+PCR_ATTR_BUILD(TCG_ALG_SHA384, sha384);
+PCR_ATTR_BUILD(TCG_ALG_SHA512, sha512);
+PCR_ATTR_BUILD(TCG_ALG_SM3_256, sm3);
 
 
 void tpm_sysfs_add_device(struct tpm_chip *chip)
@@ -513,19 +513,19 @@ void tpm_sysfs_add_device(struct tpm_chip *chip)
 	/* add one group for each bank hash */
 	for (i = 0; i < chip->nr_allocated_banks; i++) {
 		switch (chip->allocated_banks[i].alg_id) {
-		case TPM_ALG_SHA1:
+		case TCG_ALG_SHA1:
 			chip->groups[chip->groups_cnt++] = &pcr_group_sha1;
 			break;
-		case TPM_ALG_SHA256:
+		case TCG_ALG_SHA256:
 			chip->groups[chip->groups_cnt++] = &pcr_group_sha256;
 			break;
-		case TPM_ALG_SHA384:
+		case TCG_ALG_SHA384:
 			chip->groups[chip->groups_cnt++] = &pcr_group_sha384;
 			break;
-		case TPM_ALG_SHA512:
+		case TCG_ALG_SHA512:
 			chip->groups[chip->groups_cnt++] = &pcr_group_sha512;
 			break;
-		case TPM_ALG_SM3_256:
+		case TCG_ALG_SM3_256:
 			chip->groups[chip->groups_cnt++] = &pcr_group_sm3;
 			break;
 		default:
@@ -543,9 +543,7 @@ void tpm_sysfs_add_device(struct tpm_chip *chip)
 	}
 
 	/*
-	 * This will only trigger if someone has added an additional
-	 * hash to the tpm_algorithms enum without incrementing
-	 * TPM_MAX_HASHES.
+	 * Adding a new PCR hash algorithm here requires updating TPM_MAX_HASHES.
 	 */
 	WARN_ON(chip->groups_cnt > TPM_MAX_HASHES + 1);
 }
diff --git a/drivers/char/tpm/tpm1-cmd.c b/drivers/char/tpm/tpm1-cmd.c
index 7a8606e8c711..d535466af4f2 100644
--- a/drivers/char/tpm/tpm1-cmd.c
+++ b/drivers/char/tpm/tpm1-cmd.c
@@ -773,7 +773,7 @@ int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr)
  */
 int tpm1_get_pcr_allocation(struct tpm_chip *chip)
 {
-	chip->allocated_banks[0].alg_id = TPM_ALG_SHA1;
+	chip->allocated_banks[0].alg_id = TCG_ALG_SHA1;
 	chip->allocated_banks[0].digest_size = hash_digest_size[HASH_ALGO_SHA1];
 	chip->allocated_banks[0].crypto_id = HASH_ALGO_SHA1;
 	chip->nr_allocated_banks = 1;
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 4b2bb2ddc321..f2481073900f 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -22,11 +22,11 @@ module_param(disable_pcr_integrity, bool, 0444);
 MODULE_PARM_DESC(disable_pcr_integrity, "Disable integrity protection of TPM2_PCR_Extend");
 
 static const struct tpm2_hash tpm2_hash_map[] = {
-	{HASH_ALGO_SHA1, TPM_ALG_SHA1},
-	{HASH_ALGO_SHA256, TPM_ALG_SHA256},
-	{HASH_ALGO_SHA384, TPM_ALG_SHA384},
-	{HASH_ALGO_SHA512, TPM_ALG_SHA512},
-	{HASH_ALGO_SM3_256, TPM_ALG_SM3_256},
+	{HASH_ALGO_SHA1, TCG_ALG_SHA1},
+	{HASH_ALGO_SHA256, TCG_ALG_SHA256},
+	{HASH_ALGO_SHA384, TCG_ALG_SHA384},
+	{HASH_ALGO_SHA512, TCG_ALG_SHA512},
+	{HASH_ALGO_SM3_256, TCG_ALG_SM3_256},
 };
 
 int tpm2_find_hash_alg(unsigned int crypto_id)
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 2aaaad69760d..5ab0c900a547 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -149,13 +149,13 @@ static int name_size(const u8 *name)
 	u16 hash_alg = get_unaligned_be16(name);
 
 	switch (hash_alg) {
-	case TPM_ALG_SHA1:
+	case TCG_ALG_SHA1:
 		return SHA1_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA256:
+	case TCG_ALG_SHA256:
 		return SHA256_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA384:
+	case TCG_ALG_SHA384:
 		return SHA384_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA512:
+	case TCG_ALG_SHA512:
 		return SHA512_DIGEST_SIZE + 2;
 	default:
 		pr_warn("tpm: unsupported name algorithm: 0x%04x\n", hash_alg);
@@ -1049,13 +1049,13 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 
 	/* symmetric encryption parameters */
 	/* symmetric algorithm */
-	tpm_buf_append_u16(buf, TPM_ALG_AES);
+	tpm_buf_append_u16(buf, TCG_ALG_AES);
 	/* bits for symmetric algorithm */
 	tpm_buf_append_u16(buf, AES_KEY_BITS);
 	/* symmetric algorithm mode (must be CFB) */
-	tpm_buf_append_u16(buf, TPM_ALG_CFB);
+	tpm_buf_append_u16(buf, TCG_ALG_CFB);
 	/* hash algorithm for session */
-	tpm_buf_append_u16(buf, TPM_ALG_SHA256);
+	tpm_buf_append_u16(buf, TCG_ALG_SHA256);
 
 	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, buf, 0, "StartAuthSession"));
 	tpm2_flush_context(chip, null_key);
@@ -1133,7 +1133,7 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 		 * now we have the public area, compute the name of
 		 * the object
 		 */
-		put_unaligned_be16(TPM_ALG_SHA256, name);
+		put_unaligned_be16(TCG_ALG_SHA256, name);
 		sha256(&buf->data[offset_r], len, name + 2);
 	}
 
@@ -1141,12 +1141,12 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	val = tpm_buf_read_u16(buf, &offset_t);
 
 	/* key type (must be what we asked for) */
-	if (val != TPM_ALG_ECC)
+	if (val != TCG_ALG_ECC)
 		return -EINVAL;
 	val = tpm_buf_read_u16(buf, &offset_t);
 
 	/* name algorithm */
-	if (val != TPM_ALG_SHA256)
+	if (val != TCG_ALG_SHA256)
 		return -EINVAL;
 	val = tpm_buf_read_u32(buf, &offset_t);
 
@@ -1161,7 +1161,7 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 
 	/* symmetric key parameters */
 	val = tpm_buf_read_u16(buf, &offset_t);
-	if (val != TPM_ALG_AES)
+	if (val != TCG_ALG_AES)
 		return -EINVAL;
 
 	/* symmetric key length */
@@ -1171,12 +1171,12 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 
 	/* symmetric encryption scheme */
 	val = tpm_buf_read_u16(buf, &offset_t);
-	if (val != TPM_ALG_CFB)
+	if (val != TCG_ALG_CFB)
 		return -EINVAL;
 
 	/* signing scheme */
 	val = tpm_buf_read_u16(buf, &offset_t);
-	if (val != TPM_ALG_NULL)
+	if (val != TCG_ALG_NULL)
 		return -EINVAL;
 
 	/* ECC Curve */
@@ -1186,7 +1186,7 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 
 	/* KDF Scheme */
 	val = tpm_buf_read_u16(buf, &offset_t);
-	if (val != TPM_ALG_NULL)
+	if (val != TCG_ALG_NULL)
 		return -EINVAL;
 
 	/* extract public key (x and y points) */
@@ -1307,10 +1307,10 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 	 */
 
 	/* key type */
-	tpm_buf_append_u16(template, TPM_ALG_ECC);
+	tpm_buf_append_u16(template, TCG_ALG_ECC);
 
 	/* name algorithm */
-	tpm_buf_append_u16(template, TPM_ALG_SHA256);
+	tpm_buf_append_u16(template, TCG_ALG_SHA256);
 
 	/* object properties */
 	tpm_buf_append_u32(template, TPM2_OA_NULL_KEY);
@@ -1321,22 +1321,22 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 	/* BEGIN parameters: key specific; for ECC*/
 
 	/* symmetric algorithm */
-	tpm_buf_append_u16(template, TPM_ALG_AES);
+	tpm_buf_append_u16(template, TCG_ALG_AES);
 
 	/* bits for symmetric algorithm */
 	tpm_buf_append_u16(template, AES_KEY_BITS);
 
 	/* algorithm mode (must be CFB) */
-	tpm_buf_append_u16(template, TPM_ALG_CFB);
+	tpm_buf_append_u16(template, TCG_ALG_CFB);
 
 	/* scheme (NULL means any scheme) */
-	tpm_buf_append_u16(template, TPM_ALG_NULL);
+	tpm_buf_append_u16(template, TCG_ALG_NULL);
 
 	/* ECC Curve ID */
 	tpm_buf_append_u16(template, TPM2_ECC_NIST_P256);
 
 	/* KDF Scheme */
-	tpm_buf_append_u16(template, TPM_ALG_NULL);
+	tpm_buf_append_u16(template, TCG_ALG_NULL);
 
 	/* unique: key specific; for ECC it is two zero size points */
 	tpm_buf_append_u16(template, 0);
diff --git a/include/linux/tcg.h b/include/linux/tcg.h
new file mode 100644
index 000000000000..7f17ba4185b3
--- /dev/null
+++ b/include/linux/tcg.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Copyright (C) 2026 Jarkko Sakkinen <jarkko@kernel.org> */
+
+#ifndef _LINUX_TCG_H
+#define _LINUX_TCG_H
+
+/* TCG Algorithm Registry, version 2.0, Table 2: TCG_ALG_ID */
+enum tcg_algorithm {
+	TCG_ALG_SHA1		= 0x0004,
+	TCG_ALG_AES		= 0x0006,
+	TCG_ALG_KEYEDHASH	= 0x0008,
+	TCG_ALG_SHA256		= 0x000B,
+	TCG_ALG_SHA384		= 0x000C,
+	TCG_ALG_SHA512		= 0x000D,
+	TCG_ALG_NULL		= 0x0010,
+	TCG_ALG_SM3_256		= 0x0012,
+	TCG_ALG_ECC		= 0x0023,
+	TCG_ALG_CFB		= 0x0043,
+};
+
+#endif /* _LINUX_TCG_H */
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index fc446a1282e2..1bd49987dcf4 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -3,6 +3,7 @@
 #define __LINUX_TPM_COMMAND_H__
 
 #include <crypto/sha2.h>
+#include <linux/tcg.h>
 
 /*
  * == TPM 1 Family Chips ==
@@ -458,20 +459,7 @@ struct tpm2_context {
  */
 #define TPM2_MAX_PCR_BANKS	8
 
-/* If you add a new hash to this, increment TPM_MAX_HASHES below */
-enum tpm_algorithms {
-	TPM_ALG_ERROR		= 0x0000,
-	TPM_ALG_SHA1		= 0x0004,
-	TPM_ALG_AES		= 0x0006,
-	TPM_ALG_KEYEDHASH	= 0x0008,
-	TPM_ALG_SHA256		= 0x000B,
-	TPM_ALG_SHA384		= 0x000C,
-	TPM_ALG_SHA512		= 0x000D,
-	TPM_ALG_NULL		= 0x0010,
-	TPM_ALG_SM3_256		= 0x0012,
-	TPM_ALG_ECC		= 0x0023,
-	TPM_ALG_CFB		= 0x0043,
-};
+#define TPM_ALG_ERROR		0x0000
 
 /*
  * The locality (0 - 4) for a TPM, as defined in section 3.2 of the
@@ -496,10 +484,7 @@ struct tpm_bank_info {
 	u16 crypto_id;
 };
 
-/*
- * Maximum number of hashing algorithms a TPM can have.  This is
- * basically a count of every hash in tpm_algorithms above
- */
+/* Number of hash algorithms supported by the TPM PCR bank code. */
 #define TPM_MAX_HASHES		5
 
 struct tpm_digest {
diff --git a/security/integrity/ima/ima_crypto.c b/security/integrity/ima/ima_crypto.c
index 0d72b48249ee..bd8d40a9d711 100644
--- a/security/integrity/ima/ima_crypto.c
+++ b/security/integrity/ima/ima_crypto.c
@@ -342,7 +342,7 @@ int ima_calc_field_array_hash(struct ima_field_data *field_data,
 	if (rc)
 		return rc;
 
-	entry->digests[ima_sha1_idx].alg_id = TPM_ALG_SHA1;
+	entry->digests[ima_sha1_idx].alg_id = TCG_ALG_SHA1;
 
 	for (i = 0; i < NR_BANKS(ima_tpm_chip) + ima_extra_slots; i++) {
 		if (i == ima_sha1_idx)
@@ -466,7 +466,7 @@ static int ima_calc_boot_aggregate_tfm(char *digest, u16 alg_id,
 	 * in a typical PCR allocation. Registers 8-9 are only included in
 	 * non-SHA1 boot_aggregate digests to avoid ambiguity.
 	 */
-	if (alg_id != TPM_ALG_SHA1) {
+	if (alg_id != TCG_ALG_SHA1) {
 		for (i = TPM_PCR8; i < TPM_PCR10; i++) {
 			ima_pcrread(i, &d);
 			rc = crypto_shash_update(shash, d.digest,
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 30188a0ec676..9f32b2302db2 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -302,7 +302,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 
 	/* public */
 	tpm_buf_reset_sized(sized);
-	tpm_buf_append_u16(sized, TPM_ALG_KEYEDHASH);
+	tpm_buf_append_u16(sized, TCG_ALG_KEYEDHASH);
 	tpm_buf_append_u16(sized, hash);
 
 	/* key properties */
@@ -318,7 +318,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 			       private->policydigest_len);
 
 	/* public parameters */
-	tpm_buf_append_u16(sized, TPM_ALG_NULL);
+	tpm_buf_append_u16(sized, TCG_ALG_NULL);
 	tpm_buf_append_u16(sized, 0);
 
 	tpm_buf_append(buf, sized->data, sized->length);
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121978;
	b=hoaUnJKoXF1DeyCM9JYs8ft+dQxR58yvuEEHnFk+pHeHCDdCmFNtZ0TL0t1eEamFt9vw
	 kXjKG90c9q95wbeKMXZ3ANobKQDEMOwai9ECuAoREp5FhQzlDC9vCqPiBGWk+HVyHQWrr
	 sJr5AORy3zrnIS+44JcYD5A6FRT+RUF5+WnCmoPzkJ6+jhbL2vzdyCMjVfyib0Os9805s
	 fwxKgSUkffbgiuNiDPoo1LySY5d/LJ8+d3TZtK7qYst+u0OPKW58VSdIPyPZ+2uoiLfu1
	 rTBF9yUjBNToi725Eoqo4u/Z7z2VdrJh0Soaqugt5P2ho7U0N178CV0j+9oX0nX52OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZHg0FJ1ttYg1iCUsBKmwfhNPDHiDlrydPofeW+rqo/I=;
	b=qk2O/q5Ez1L9Xc7k/Y32uLZcr1FBvZqzEVsuofTW9Ec6RWFaHml6OmKYGC5cI2am+LJ6
	 ndvqRwGkV3aHwtT8RMnaM5ZdQyC3SjYX/3baH1Y5rE4tKeI/OlUZzOJwm3FsB1RBB4eBJ
	 +ObbBZnGFEql8c5TN+JfqGcJj29noMANFVh7I870ZUgzrXZ3C6LNIQTocl5s5s+gWfe6t
	 Al+ZEVR2PNYkEr0IoNGmAPkXlkdhXLGkj80yI6calAFKGoosorJ5fIXPgK304F4hAiIsA
	 PQXTZ79nVOICK1nmXcN+db7L60oO4yJfULxylJtQ402at+2WJk2pxsr3OalRR9uYgMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaUbGvqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 30B14606A31A;
	Sun, 13 Dec 2026 00:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaUbGvqW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7EB911F00936;
	Sun, 13 Dec 2026 00:32:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121978;
	bh=ZHg0FJ1ttYg1iCUsBKmwfhNPDHiDlrydPofeW+rqo/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eaUbGvqWPx8ys4B57RuV2AnZhvT8IHkM+5mpgcMvR8gVG2Hac1pH0orJNKJhKWtBi
	 A3uieo4/lvnq8Pgv1OuW3a4Q27Uk/Mj8axcLCUPLNEp1K91kn8pI4IvsmYQN88+/0z
	 gAqg4t1xHmvizGHjqqZOFUPTLG03K1dt17fcpDc3Ou9FXIFydTE5Asmnu+4dmyvfh+
	 DqPYH3347F+EpmfitLtz1x3KM2TOmBGlFWl03bKV9ftGi+1UE9W/LbJhw/kC+8L7rW
	 497HFWr2V1Wno7Qa8H3DCTxJ9x8dMt3l45VRmltUaxtTAOONuItZYIwDbmnn2ysjlo
	 xrc0Uy/nSB2ag==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH 2/2] tpm: Replace CONFIG_TCG_TPM2_HMAC with tpm.integrity
Date: Sun, 13 Dec 2026 02:29:51 +0200
Message-ID: <20261213002951.116290-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213002951.116290-1-jarkko@kernel.org>
References: <20261213002951.116290-1-jarkko@kernel.org>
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

CONFIG_TCG_TPM2_HMAC enforces distributions to calculate the feature
cost by the whole spectrum of computer hardware.

Introduce a new kernel command-line option:

	tpm.integrity=1

The default value is zero.

The already pre-existing tpm.disable_pcr_integrity is retained as an
override for TPM2_PCR_Extend.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 .../admin-guide/kernel-parameters.txt         | 20 ++++++----
 Documentation/security/tpm/tpm-security.rst   | 12 ++++--
 drivers/char/tpm/Kconfig                      | 19 ++--------
 drivers/char/tpm/tpm-chip.c                   |  9 +----
 drivers/char/tpm/tpm-sysfs.c                  | 14 +++++--
 drivers/char/tpm/tpm.h                        |  8 +---
 drivers/char/tpm/tpm2-cmd.c                   | 20 ++++++----
 drivers/char/tpm/tpm2-sessions.c              | 31 +++++-----------
 include/linux/tpm.h                           | 37 -------------------
 security/keys/trusted-keys/trusted_tpm2.c     |  2 +-
 10 files changed, 61 insertions(+), 111 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 1653b0424cce..326b090be9b0 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7825,13 +7825,19 @@ Kernel parameters
 			Duration of each verbose-printk() sleep in jiffies.
 
 	tpm.disable_pcr_integrity= [HW,TPM]
-			Do not protect PCR registers from unintended physical
-			access, or interposers in the bus by the means of
-			having an integrity protected session wrapped around
-			TPM2_PCR_Extend command. Consider this in a situation
-			where TPM is heavily utilized by IMA, thus protection
-			causing a major performance hit, and the space where
-			machines are deployed is by other means guarded.
+			Disable HMAC protection for TPM2_PCR_Extend only.
+			This can reduce the overhead of frequent IMA
+			measurements. Has no effect unless tpm.integrity=1.
+			Format: <bool>
+			Default: 0
+
+	tpm.integrity= [HW,TPM]
+			Use HMAC sessions to authenticate supported TPM 2.0
+			commands and responses issued by the kernel and to
+			encrypt sensitive parameters. This does not affect
+			commands submitted from userspace.
+			Format: <bool>
+			Default: 0
 
 	tpm_crb_ffa.busy_timeout_ms= [ARM64,TPM]
 			Maximum time in milliseconds to retry sending a message
diff --git a/Documentation/security/tpm/tpm-security.rst b/Documentation/security/tpm/tpm-security.rst
index 4f633f251033..5082166ebb04 100644
--- a/Documentation/security/tpm/tpm-security.rst
+++ b/Documentation/security/tpm/tpm-security.rst
@@ -147,10 +147,14 @@ decryption sessions.
 Protection Types
 ----------------
 
-For every in-kernel operation we use null primary salted HMAC to
-protect the integrity.  Additionally, we use parameter encryption to
-protect key sealing and parameter decryption to protect key unsealing
-and random number generation.
+Set ``tpm.integrity=1`` on the kernel command line to enable TPM 2.0
+HMAC sessions salted with the null primary key.  By default, the kernel
+neither creates this key nor exposes its name in sysfs.
+
+The kernel uses HMAC sessions for PCR extensions, trusted key sealing
+and unsealing, and random number generation.  It also encrypts sensitive
+parameters for sealing, unsealing and random number generation.  Set
+``tpm.disable_pcr_integrity=1`` to exclude PCR extensions.
 
 Null Primary Key Certification in Userspace
 ===========================================
diff --git a/drivers/char/tpm/Kconfig b/drivers/char/tpm/Kconfig
index 35aff3003a32..b8dacd9ac809 100644
--- a/drivers/char/tpm/Kconfig
+++ b/drivers/char/tpm/Kconfig
@@ -8,7 +8,11 @@ menuconfig TCG_TPM
 	depends on HAS_IOMEM
 	imply SECURITYFS
 	select CRYPTO
+	select CRYPTO_ECDH
 	select CRYPTO_HASH_INFO
+	select CRYPTO_LIB_AESCFB
+	select CRYPTO_LIB_SHA256
+	select CRYPTO_LIB_UTILS
 	help
 	  If you have a TPM security chip in your system, which
 	  implements the Trusted Computing Group's specification,
@@ -27,21 +31,6 @@ menuconfig TCG_TPM
 
 if TCG_TPM
 
-config TCG_TPM2_HMAC
-	bool "Use HMAC and encrypted transactions on the TPM bus"
-	default n
-	select CRYPTO_ECDH
-	select CRYPTO_LIB_AESCFB
-	select CRYPTO_LIB_SHA256
-	select CRYPTO_LIB_UTILS
-	help
-	  Setting this causes us to deploy a scheme which uses request
-	  and response HMACs in addition to encryption for
-	  communicating with the TPM to prevent or detect bus snooping
-	  and interposer attacks (see tpm-security.rst).  Saying Y
-	  here adds some encryption overhead to all kernel to TPM
-	  transactions.
-
 config HW_RANDOM_TPM
 	bool "TPM HW Random Number Generator support"
 	depends on TCG_TPM && HW_RANDOM && !(TCG_TPM=y && HW_RANDOM=m)
diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 0be5dbfaa72e..435001c19cdd 100644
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
 
@@ -615,15 +613,10 @@ EXPORT_SYMBOL_GPL(tpm_chip_register);
  */
 void tpm_chip_unregister(struct tpm_chip *chip)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
-	int rc;
-
-	rc = tpm_try_get_ops(chip);
-	if (!rc) {
+	if (tpm_integrity && !tpm_try_get_ops(chip)) {
 		tpm2_end_auth_session(chip);
 		tpm_put_ops(chip);
 	}
-#endif
 
 	tpm_del_legacy_sysfs(chip);
 	if (tpm_is_hwrng_enabled(chip))
diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index d915307ae833..4aec0f03329b 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -313,7 +313,6 @@ static ssize_t tpm_version_major_show(struct device *dev,
 }
 static DEVICE_ATTR_RO(tpm_version_major);
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 static ssize_t null_name_show(struct device *dev, struct device_attribute *attr,
 			      char *buf)
 {
@@ -326,7 +325,6 @@ static ssize_t null_name_show(struct device *dev, struct device_attribute *attr,
 	return size;
 }
 static DEVICE_ATTR_RO(null_name);
-#endif
 
 static struct attribute *tpm1_dev_attrs[] = {
 	&dev_attr_pubek.attr,
@@ -345,9 +343,7 @@ static struct attribute *tpm1_dev_attrs[] = {
 
 static struct attribute *tpm2_dev_attrs[] = {
 	&dev_attr_tpm_version_major.attr,
-#ifdef CONFIG_TCG_TPM2_HMAC
 	&dev_attr_null_name.attr,
-#endif
 	NULL
 };
 
@@ -355,8 +351,18 @@ static const struct attribute_group tpm1_dev_group = {
 	.attrs = tpm1_dev_attrs,
 };
 
+static umode_t tpm2_attr_is_visible(struct kobject *kobj, struct attribute *attr,
+				    int n)
+{
+	if (attr == &dev_attr_null_name.attr && !tpm_integrity)
+		return 0;
+
+	return attr->mode;
+}
+
 static const struct attribute_group tpm2_dev_group = {
 	.attrs = tpm2_dev_attrs,
+	.is_visible = tpm2_attr_is_visible,
 };
 
 struct tpm_pcr_attr {
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 212ca2410c93..2817e5ad0a1b 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -57,6 +57,7 @@ extern dev_t tpm_devt;
 extern const struct file_operations tpm_fops;
 extern const struct file_operations tpmrm_fops;
 extern struct idr dev_nums_idr;
+extern bool tpm_integrity;
 
 ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz);
 int tpm_get_timeouts(struct tpm_chip *);
@@ -143,13 +144,6 @@ void tpm_bios_log_teardown(struct tpm_chip *chip);
 int tpm_dev_common_init(void);
 void tpm_dev_common_exit(void);
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 int tpm2_sessions_init(struct tpm_chip *chip);
-#else
-static inline int tpm2_sessions_init(struct tpm_chip *chip)
-{
-	return 0;
-}
-#endif
 
 #endif
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index d58c306f7d93..4c2c7cdb9015 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -17,6 +17,10 @@
 #include <crypto/hash_info.h>
 #include <linux/unaligned.h>
 
+bool tpm_integrity __ro_after_init;
+module_param_named(integrity, tpm_integrity, bool, 0444);
+MODULE_PARM_DESC(integrity, "Use TPM 2.0 HMAC sessions and parameter encryption");
+
 static bool disable_pcr_integrity;
 module_param(disable_pcr_integrity, bool, 0444);
 MODULE_PARM_DESC(disable_pcr_integrity, "Disable integrity protection of TPM2_PCR_Extend");
@@ -174,10 +178,11 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 		    struct tpm_digest *digests)
 {
 	struct tpm_buf *buf __free(kfree) = NULL;
+	bool integrity = tpm_integrity && !disable_pcr_integrity;
 	int rc;
 	int i;
 
-	if (!disable_pcr_integrity) {
+	if (integrity) {
 		rc = tpm2_start_auth_session(chip);
 		if (rc)
 			return rc;
@@ -185,7 +190,7 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 
 	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
 	if (!buf) {
-		if (!disable_pcr_integrity)
+		if (integrity)
 			tpm2_end_auth_session(chip);
 		return -ENOMEM;
 	}
@@ -193,7 +198,7 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_PCR_EXTEND);
 
-	if (!disable_pcr_integrity) {
+	if (integrity) {
 		rc = tpm_buf_append_name(chip, buf, pcr_idx, NULL);
 		if (rc) {
 			tpm2_end_auth_session(chip);
@@ -213,14 +218,14 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 			       chip->allocated_banks[i].digest_size);
 	}
 
-	if (!disable_pcr_integrity) {
+	if (integrity) {
 		rc = tpm_buf_fill_hmac_session(chip, buf);
 		if (rc)
 			return rc;
 	}
 
 	rc = tpm_transmit_cmd(chip, buf, 0, "attempting extend a PCR value");
-	if (!disable_pcr_integrity)
+	if (integrity)
 		rc = tpm_buf_check_hmac_response(chip, buf, rc);
 
 	return rc;
@@ -268,7 +273,7 @@ int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 
 	do {
 		tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_GET_RANDOM);
-		if (tpm2_chip_auth(chip)) {
+		if (chip->auth) {
 			tpm_buf_append_hmac_session(chip, buf,
 						    TPM2_SA_ENCRYPT |
 						    TPM2_SA_CONTINUE_SESSION,
@@ -746,7 +751,8 @@ int tpm2_auto_startup(struct tpm_chip *chip)
 	if (rc)
 		goto out;
 
-	rc = tpm2_sessions_init(chip);
+	if (tpm_integrity)
+		rc = tpm2_sessions_init(chip);
 
 out:
 	/*
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 9608e545602c..a25575e19292 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -140,7 +140,6 @@ struct tpm2_auth {
 	u8 name[AUTH_MAX_NAMES][2 + SHA512_DIGEST_SIZE];
 };
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 /*
  * Name Size based on TPM algorithm (assumes no hash bigger than 255)
  */
@@ -212,7 +211,6 @@ static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	memcpy(name, &buf->data[offset], rc);
 	return name_size_alg;
 }
-#endif /* CONFIG_TCG_TPM2_HMAC */
 
 /**
  * tpm_buf_append_name() - add a handle area to the buffer
@@ -241,27 +239,23 @@ static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 			u32 handle, u8 *name)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
 	enum tpm2_mso_type mso = tpm2_handle_mso(handle);
-	struct tpm2_auth *auth;
+	struct tpm2_auth *auth = chip->auth;
 	u16 name_size_alg;
 	int slot;
 	int ret;
-#endif
 
-	if (!tpm2_chip_auth(chip)) {
+	if (!auth) {
 		tpm_buf_append_handle(buf, handle);
 		return 0;
 	}
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 	slot = (tpm_buf_length(buf) - TPM_HEADER_SIZE) / 4;
 	if (slot >= AUTH_MAX_NAMES) {
 		dev_err(&chip->dev, "too many handles\n");
 		ret = -EIO;
 		goto err;
 	}
-	auth = chip->auth;
 	if (auth->session != tpm_buf_length(buf)) {
 		dev_err(&chip->dev, "session state malformed");
 		ret = -EIO;
@@ -295,14 +289,11 @@ int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 	auth->name_h[slot] = handle;
 	if (name)
 		memcpy(auth->name[slot], name, name_size_alg);
-#endif
 	return 0;
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 err:
 	tpm2_end_auth_session(chip);
 	return tpm_ret_to_err(ret);
-#endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_name);
 
@@ -361,18 +352,15 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 				 u8 attributes, u8 *passphrase,
 				 int passphrase_len)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
 	u8 nonce[SHA256_DIGEST_SIZE];
-	struct tpm2_auth *auth;
+	struct tpm2_auth *auth = chip->auth;
 	u32 len;
-#endif
 
-	if (!tpm2_chip_auth(chip)) {
+	if (!auth) {
 		tpm_buf_append_auth(chip, buf, passphrase, passphrase_len);
 		return;
 	}
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 	/* The first write to /dev/tpm{rm0} will flush the session. */
 	attributes |= TPM2_SA_CONTINUE_SESSION;
 
@@ -383,7 +371,6 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 	while (passphrase && passphrase_len > 0 && passphrase[passphrase_len - 1] == '\0')
 		passphrase_len--;
 
-	auth = chip->auth;
 	auth->attrs = attributes;
 	auth->passphrase_len = passphrase_len;
 	if (passphrase_len)
@@ -415,12 +402,9 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 	/* and put a placeholder for the hmac */
 	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
 	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
-#endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
-#ifdef CONFIG_TCG_TPM2_HMAC
-
 static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 			       u32 *handle, u8 *name);
 
@@ -609,6 +593,9 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	struct hmac_sha256_ctx hctx;
 	int ret;
 
+	if (!tpm_integrity)
+		return 0;
+
 	if (!auth) {
 		ret = -EIO;
 		goto err;
@@ -1007,6 +994,9 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	u32 null_key;
 	int rc;
 
+	if (!tpm_integrity)
+		return 0;
+
 	if (chip->auth) {
 		dev_dbg_once(&chip->dev, "auth session is active\n");
 		return 0;
@@ -1425,4 +1415,3 @@ int tpm2_sessions_init(struct tpm_chip *chip)
 
 	return rc;
 }
-#endif /* CONFIG_TCG_TPM2_HMAC */
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 0f97abc82846..9c031696e3a4 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -160,7 +160,6 @@ struct tpm_chip {
 	/* active locality */
 	int locality;
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 	/* details for communication security via sessions */
 
 	/* saved context for NULL seed */
@@ -170,7 +169,6 @@ struct tpm_chip {
 	u8 null_ec_key_x[EC_PT_SZ];
 	u8 null_ec_key_y[EC_PT_SZ];
 	struct tpm2_auth *auth;
-#endif
 };
 
 static inline enum tpm2_mso_type tpm2_handle_mso(u32 handle)
@@ -297,15 +295,6 @@ static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
 }
 #endif
 
-static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
-{
-#ifdef CONFIG_TCG_TPM2_HMAC
-	return chip->auth;
-#else
-	return NULL;
-#endif
-}
-
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 			u32 handle, u8 *name);
 void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
@@ -314,36 +303,10 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
 			 u8 *passphrase, int passphraselen);
 
-#ifdef CONFIG_TCG_TPM2_HMAC
-
 int tpm2_start_auth_session(struct tpm_chip *chip);
 int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
 int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 				int rc);
 void tpm2_end_auth_session(struct tpm_chip *chip);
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
-#endif	/* CONFIG_TCG_TPM2_HMAC */
 
 #endif
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index d1888bc941bd..14ac7acb6810 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -538,7 +538,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		tpm2_buf_append_auth(buf, private->policyhandle,
 				     NULL /* nonce */, 0, 0,
 				     private->blobauth, private->blobauth_len);
-		if (tpm2_chip_auth(chip))
+		if (chip->auth)
 			tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
 						    NULL, 0);
 	}
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214616;
	b=U2hNZY2VmA+HK/14yyoF4y5LGEyP8N8TPV5b+ROVcGmLX/9DcGYnhRsj2w9m8aZoYWMz
	 S+1eFRWyFpZNjNM1GefnyYcAPrILpaBk4ysUqA77yyHT7EOU7/Svb1uqsRficgKfzFLPE
	 UvuOrrASrAIgIkOgGHseZdx1mF4Znx42OIzIKmMxFPx1fSE+1efJRUFDjKvvoMS7rmIdF
	 EeAGdNvdRMzbDVHoMcvQea3car0Soo/legt8An35BDj6LTVqldjW+dCuLD6VDowHajDrU
	 Lyf+/yONC9W/tHdX3uUgl0VvsRDVafN/ffmFEicWOUZXFUfPvh6Y0rJCI/7JjU7b/RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3pCmrT2JtPmV+7LnhxvYQFvGmj+vAayhHpsKERs7om4=;
	b=5Ov1kitGLQ4YZWMqMFECiADLpMvrMiQffufDhNMly48nRvXN30AS5afEUMQcFCtjUR0G
	 a+TRE9tNk1JGknQms4tDIatrAscZS7N9+pdJi8b42rDy8XPKDop/Y6vUgXKVwzVfp81ys
	 oCTTuuk7lHU25od3WEnKeaTnHuKmkQADGp/EOjwd/QY3+wxA6pZEK51tTIntwEFK+gi8b
	 GgNl047kQd+uYK0p+Ihxyje+trSgvsTt+3opdKvjglSdiShRz10ZEknCs5GxX6KAV/Ucd
	 QvJd30XvBXsdwlC3F/7aJOBL349ZiezvsU3Ezr1jPEa09U3+u7dPuYLfwdUa5dSO/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i7eRTyA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4F9B0606A331;
	Mon, 14 Dec 2026 02:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7eRTyA/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 92C881F01569;
	Mon, 14 Dec 2026 02:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214616;
	bh=3pCmrT2JtPmV+7LnhxvYQFvGmj+vAayhHpsKERs7om4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i7eRTyA/buM3nsInu9oRBYZWjfHOR++uaMZQX4MRvNOSJRIk8n3Lrsv9eHGbab1Kt
	 tOGMFxQ5l3V2UlTZp+2YXX0S5eLPcMPFeVpAVv3QOkw8TsPruXdQUU0wmtAL8U4opr
	 urK5VLrX4+Hb15KTr6SX9euCkz3x8nCuVVkyN2mJX9PmPGLHwLXikxzIRGYhzQRqS4
	 pDR4oUKMYjCZCPZgdma2/xvSC35xfE6h608r4b6alsnJvRc18RvSQ0JgB66HoDrKVL
	 aZJMakzEeq64YbWmGogFLa1Q5nc9fkVd5LA4fXGzVypvkkUImW7L39rgiUrVe33c2a
	 TLpiDXo8Jq/wQ==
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
	stable@vger.kernel.org
Subject: [PATCH v2 06/32] tpm2-sessions: Drop TPM2_NAME_SIZE
Date: Mon, 14 Dec 2026 04:13:53 +0200
Message-ID: <20261214021420.1799762-7-jarkko@kernel.org>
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

TPM2_NAME_SIZE was left to include/linux/tpm.h when the base definitions
were consolidated. Switch struct tpm2_auth to TPM2_MAX_NAME_SIZE and
convert TPM2_NAME_SIZE users to TPM2_NULL_NAME_SIZE, removing the
redundant TPM2_NAME_SIZE definition.

Cc: stable@vger.kernel.org # v7.3+
Fixes: 88c5a62c3af7 ("tpm: Move TPM common base definitions to the command header")
Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm-sysfs.c     | 2 +-
 drivers/char/tpm/tpm2-sessions.c | 2 +-
 include/linux/tpm.h              | 8 +-------
 3 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index 91aa989fafae..5ba7fedf2514 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -318,7 +318,7 @@ static ssize_t null_name_show(struct device *dev, struct device_attribute *attr,
 			      char *buf)
 {
 	struct tpm_chip *chip = to_tpm_chip(dev);
-	int size = TPM2_NAME_SIZE;
+	int size = TPM2_NULL_NAME_SIZE;
 
 	bin2hex(buf, chip->null_key_name, size);
 	size *= 2;
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 51936aa81b5c..090ad64a0469 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -137,7 +137,7 @@ struct tpm2_auth {
 	 * we must compute and remember
 	 */
 	u32 name_h[AUTH_MAX_NAMES];
-	u8 name[AUTH_MAX_NAMES][2 + SHA512_DIGEST_SIZE];
+	u8 name[AUTH_MAX_NAMES][TPM2_MAX_NAME_SIZE];
 };
 
 #ifdef CONFIG_TCG_TPM2_HMAC
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 0db277af45c3..84c8fe226235 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -94,12 +94,6 @@ struct tpm_chip_seqops {
 /* Fixed define for the curve we use which is NIST_P256 */
 #define EC_PT_SZ	32
 
-/*
- * fixed define for the size of a name.  This is actually HASHALG size
- * plus 2, so 32 for SHA256
- */
-#define TPM2_NAME_SIZE	34
-
 /*
  * The maximum size for an object context
  */
@@ -166,7 +160,7 @@ struct tpm_chip {
 	/* saved context for NULL seed */
 	u8 null_key_context[TPM2_MAX_CONTEXT_SIZE];
 	 /* name of NULL seed */
-	u8 null_key_name[TPM2_NAME_SIZE];
+	u8 null_key_name[TPM2_NULL_NAME_SIZE];
 	u8 null_ec_key_x[EC_PT_SZ];
 	u8 null_ec_key_y[EC_PT_SZ];
 	struct tpm2_auth *auth;
-- 
2.47.3


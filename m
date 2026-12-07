Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661379;
	b=H3hWOrWQ/vPZqHqHsqB45gMQ3Nx0ctUxHjSfWVDZr6DbNmnUnQlF3lgjTY59z3xCGNM/
	 D8UUnsDd6sR3/j11ko8agUrnP8Lp2LPOjaxee1+kQ8a1/9fL8drxyzd6bqHcnp2nhMgk3
	 FqjPzL777f771VLstOhBs6TApwbl0WW679jz3g/Qhus8EAor6pKyMiWyDV8QPER/P+n4G
	 Xuqz2UrvM4HmJDO3lO5hf5EXhXuRX+DWtSGu/p0ddQVyOnICOAicoDCBZ437QgJM8sRWj
	 3SNMSPX8RWEjtuVDudteBfeKq0b5tM2ILv0ktcj3nktz43VgRqHF9hDePLgTrcN4TBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c9BtdyPX+1xOZi0i5TVYJLdr5nzg2E2QiYi8F/eozzA=;
	b=AGKWju32zM8KCa218lO402fR8MYjxePH4jPRxcjhNIpmddA3dsgUmZoiZKKVfKjuOOXF
	 UOfSnKKqpOsbyw1OgNxH52OkphIvOAtgL2bReI8Jw6XNHpCIe2tWogUune2m9QfnP8uw7
	 Vuzpv+odYaU84VFyOVYcUDV8UFwikJ2pk4bUQf2EjpZQZfjt8ZQeqzr8Mzcwd1EDxkB36
	 wwZEYANrcv7hHB5aL0qXCZEEsF9l8AyeBjXxKWBhvfXJ2hmuyA5cbQ6869VYvCRAKvpKK
	 XyJgS0X1H7/AH/MDNufeYYziBkRsmO+uKrhG7ZA4JsAHrpLIqnSYkjTvkfcSs4FpXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZTDXCSj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4BD1A606A33C;
	Mon,  7 Dec 2026 16:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZTDXCSj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3A43F1F00A07;
	Mon,  7 Dec 2026 16:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661378;
	bh=c9BtdyPX+1xOZi0i5TVYJLdr5nzg2E2QiYi8F/eozzA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PZTDXCSjhHnxiQJi5R89rsRm8FGR2HFJ+dTH4A+hQJNbWkB7lRRQl37JnGnX1FsJJ
	 054wW9rkFaxVP8B84F1lUBYRv80KcImyGaJhyV2PD0fG0aK9kEs0g8YYo6TVQUerPq
	 9GTgB+gcCTHGLz20FGkMA9eI2I7DPEaRGS10fC2dXXLWXQG7N4ted4jNUqyUAMhVMK
	 n3Aj0awrUXjdbq0iqS4v3ZiaKg4o3zqO35QwO8boebw/mSI3c+HxIriwY/0K1BlKjz
	 cCrsftgrl3Zlieazn7olxAyD2UYPY/50AfYbgpkijUs468wBJYZueValpziqu93779
	 qbYC1bGP3LrCg==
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
	Trevor Gross <tmgross@umich.edu>,
	stable@vger.kernel.org,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH 02/14] tpm2-sessions: Drop TPM2_NAME_SIZE
Date: Mon,  7 Dec 2026 18:35:42 +0200
Message-ID: <20261207163555.1045690-3-jarkko@kernel.org>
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
index d915307ae833..0f726cf65189 100644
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
index 2aaaad69760d..7afcfaaf84d9 100644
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


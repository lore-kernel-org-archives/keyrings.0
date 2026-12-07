Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661405;
	b=bUuujF0nR7En59urcb/qxy1Gub6BUXwwRBVstQtxobSH5rLbDF0CkE237wyfXl8xIf68
	 9hrAeM2FHX8VY/Fr3zRbGvCcmhezAMkc0ik3JB1ib/PuyA1EjiX+HJvRhlpUmdYxScgAs
	 209l8nBX2yExrSc3nKPzg1vmrg7goe2oU2ZFx/ePehqVEO4PM6+Md1kzvwCDeR+B5/fBc
	 2DfcMGyRaP4snkDR23fVdyZ5LK4V1ElNaNRj2Wodb5GjIWKN/2j/x8rEhlzBMIqGNS8gq
	 xHR+vESCyAuKp13v28qpeua00W70gBe6JQQ7ROq9E04v56T/eXQ4gpAVrVR/Qk+3MRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iHEiVAVEZTowBUU2pYXXwJbFjikdiED1S2upM+z2qJ0=;
	b=cgK+KL+1uyk13Lal9muGkRb2Z3WcGNfLp9vrkmaaMskjeRinJ4jVRq/lGxdnS5PeRHgU
	 cXhfBBb0LeOUGZdIOnwAdR1S2cEfeu2ZssUFSM9r9lxkWnv0WwaqpkSvdMQ4fQE/twzED
	 4jGpHpNPJaN2uzSnoCUDIybaIs0nk94pqv6wz/ooQNZly72IF3rOXrBjwoHD8TB0AFieZ
	 BjGnQjACsqEOtRdUZYIhS1SiGClM0ux1v22fw0HXSOLY8cc7fCDp47tptaHyx+Akxz3B2
	 p5MHNFGmYkHlpbZi3Y2VqMNLQKe66Kw/5A+OU7n1LTTPg/uYopUXKJvEOI2PJjxebmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bb+uz4am;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AD46A606A681;
	Mon,  7 Dec 2026 16:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bb+uz4am
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C36A51F00A07;
	Mon,  7 Dec 2026 16:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661405;
	bh=iHEiVAVEZTowBUU2pYXXwJbFjikdiED1S2upM+z2qJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bb+uz4amhl7Ytmsse16AVX9Gr0XHX9nQA3jNqz7OefoZRvdLB9Fj46LF2R7S5Cj+b
	 Jdw9NkCOEtcuCZizB6ub3SzeNBNCkRM+umu0g09wwwFBD81T31udRe+246CUIfPXYo
	 iQ3YFpaF7HUK3uhcgdTE+yvm1S2d9EZ6knqUUFfIZZ/WLOjuiBcoOHQ3LYXHS8zVdD
	 R/2Na5g5p480nFG3ZRtOkyhq4doqtXNB5hAlRlmahU8BUTwgc5+cwBuYCeDMDPSevV
	 6c6Hx3by4BKiokHyE1r8kMsoBEUbclp5m/r6pqvYJgEdJkzo90R3v+6ZTSowHGDAGc
	 CCQyOhRJTNcVg==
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
Subject: [PATCH 09/14] tpm: Add persistent hierarchies to tpm2_create_primary()
Date: Mon,  7 Dec 2026 18:35:49 +0200
Message-ID: <20261207163555.1045690-10-jarkko@kernel.org>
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

TPMKey files can specify a 0x40 MSO permanent handle as parent, requiring
TPM2_CreatePrimary with the TCG H-2 NIST P-256 template [1].

Populate chip->null_ec_key_{x,y} in tpm2_parse_create_primary() only for
TPM2_RH_NULL.

Verify the returned key name against the locally computed TPMT_PUBLIC
digest, and flush the transient handle on validation failure.

[1] TPMKey format draft, section 3.1.8:
https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-3.1.8

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-sessions.c | 191 ++++++++++++++++---------------
 1 file changed, 97 insertions(+), 94 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 89cf2665a934..69e772e61db8 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1124,10 +1124,11 @@ int tpm2_sessions_init(struct tpm_chip *chip)
 	return rc;
 }
 #endif /* CONFIG_TCG_TPM2_HMAC */
+
 /*
- * A mask containing the object attributes for the kernel held null primary key
- * used in HMAC encryption. For more information on specific attributes look up
- * to "8.3 TPMA_OBJECT (Object Attributes)".
+ * A mask containing the object attributes for the TCG mandated H-2 ECC P-256
+ * primary storage key template. For more information on specific attributes
+ * look up "8.3 TPMA_OBJECT (Object Attributes)".
  */
 #define TPM2_OA_NULL_KEY ( \
 	TPM2_OA_NO_DA | \
@@ -1157,21 +1158,23 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 {
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	off_t offset_r = TPM_HEADER_SIZE, offset_t;
-	u16 len = TPM_HEADER_SIZE;
+	u8 resp_name[TPM2_NULL_NAME_SIZE];
 	u32 total_len = be32_to_cpu(head->length);
 	u32 val32, param_len, keyhandle;
-	u16 val;
+#ifdef CONFIG_TCG_TPM2_HMAC
+	const u8 *ec_x, *ec_y;
+#endif
+	int rc = -EIO;
+	u16 val, len;
 
 	if (!tpm_buf_read_u32(buf, &offset_r, &keyhandle))
 		return -EIO;
 
-	if (handle)
-		*handle = keyhandle;
-	else
-		tpm2_flush_context(chip, keyhandle);
-
 	if (!tpm_buf_read_u32(buf, &offset_r, &param_len))
-		return -EIO;
+		goto err;
+	if (total_len < TPM_HEADER_SIZE + 8 ||
+	    param_len > total_len - TPM_HEADER_SIZE - 8)
+		goto err_inval;
 
 	/*
 	 * param_len doesn't include the header, but all the other
@@ -1180,185 +1183,185 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	 */
 	param_len += TPM_HEADER_SIZE;
 
-	if (param_len + 8 > total_len)
-		return -EINVAL;
-
 	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		return -EIO;
-
+		goto err;
 	offset_t = offset_r;
-	if (offset_r + len > tpm_buf_length(buf))
-		return -EINVAL;
-	if (name) {
-		/*
-		 * now we have the public area, compute the name of
-		 * the object
-		 */
-		put_unaligned_be16(TPM_ALG_SHA256, name);
-		sha256(&buf->data[offset_r], len, name + 2);
-	}
+	offset_r += len;
+	if (offset_r > param_len || offset_r > tpm_buf_length(buf))
+		goto err_inval;
+
+	/*
+	 * Now we have the public area, compute the name of the object.
+	 */
+	put_unaligned_be16(TPM_ALG_SHA256, resp_name);
+	sha256(&buf->data[offset_t], len, resp_name + 2);
 
 	/* validate the public key */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
+		goto err;
 
 	/* key type (must be what we asked for) */
 	if (val != TPM_ALG_ECC)
-		return -EINVAL;
+		goto err_inval;
 
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
+		goto err;
 
 	/* name algorithm */
 	if (val != TPM_ALG_SHA256)
-		return -EINVAL;
+		goto err_inval;
 
 	if (!tpm_buf_read_u32(buf, &offset_t, &val32))
-		return -EIO;
+		goto err;
 
 	/* object properties */
 	if (val32 != TPM2_OA_NULL_KEY)
-		return -EINVAL;
+		goto err_inval;
 
 	/* auth policy (empty) */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
-
+		goto err;
 	if (val != 0)
-		return -EINVAL;
+		goto err_inval;
 
 	/* symmetric key parameters */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
-
+		goto err;
 	if (val != TPM_ALG_AES)
-		return -EINVAL;
+		goto err_inval;
 
 	/* symmetric key length */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
-
+		goto err;
 	if (val != AES_KEY_BITS)
-		return -EINVAL;
+		goto err_inval;
 
 	/* symmetric encryption scheme */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
-
+		goto err;
 	if (val != TPM_ALG_CFB)
-		return -EINVAL;
+		goto err_inval;
 
 	/* signing scheme */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
-
+		goto err;
 	if (val != TPM_ALG_NULL)
-		return -EINVAL;
+		goto err_inval;
 
 	/* ECC Curve */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
-
+		goto err;
 	if (val != TPM2_ECC_NIST_P256)
-		return -EINVAL;
+		goto err_inval;
 
 	/* KDF Scheme */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
-
+		goto err;
 	if (val != TPM_ALG_NULL)
-		return -EINVAL;
+		goto err_inval;
 
 	/* extract public key (x and y points) */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
-
-	if (val != EC_PT_SZ)
-		return -EINVAL;
+		goto err;
+	if (val != EC_PT_SZ || offset_t + val > offset_r)
+		goto err_inval;
 #ifdef CONFIG_TCG_TPM2_HMAC
-	memcpy(chip->null_ec_key_x, &buf->data[offset_t], val);
+	ec_x = &buf->data[offset_t];
 #endif
 	offset_t += val;
 
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		return -EIO;
-
-	if (val != EC_PT_SZ)
-		return -EINVAL;
+		goto err;
+	if (val != EC_PT_SZ || offset_t + val > offset_r)
+		goto err_inval;
 #ifdef CONFIG_TCG_TPM2_HMAC
-	memcpy(chip->null_ec_key_y, &buf->data[offset_t], val);
+	ec_y = &buf->data[offset_t];
 #endif
 	offset_t += val;
 
-	/* original length of the whole TPM2B */
-	offset_r += len;
-
 	/* should have exactly consumed the TPM2B public structure */
 	if (offset_t != offset_r)
-		return -EINVAL;
-	if (offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* creation data (skip) */
 	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		return -EIO;
-
+		goto err;
 	offset_r += len;
 	if (offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* creation digest (must be sha256) */
 	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		return -EIO;
-
+		goto err;
 	offset_r += len;
 	if (len != SHA256_DIGEST_SIZE || offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* TPMT_TK_CREATION follows */
 	/* tag, must be TPM_ST_CREATION (0x8021) */
 	if (!tpm_buf_read_u16(buf, &offset_r, &val))
-		return -EIO;
-
+		goto err;
 	if (val != TPM2_ST_CREATION || offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* hierarchy */
 	if (!tpm_buf_read_u32(buf, &offset_r, &val32))
-		return -EIO;
-
+		goto err;
 	if (val32 != hierarchy || offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* the ticket digest HMAC (might not be sha256) */
 	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		return -EIO;
-
+		goto err;
 	offset_r += len;
 	if (offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/*
 	 * finally we have the name, which is a sha256 digest plus a 2
 	 * byte algorithm type
 	 */
 	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		return -EIO;
+		goto err;
+	if (offset_r + len != param_len + 8 || len != sizeof(resp_name))
+		goto err_inval;
+	if (offset_r + len > tpm_buf_length(buf))
+		goto err;
 
-	if (offset_r + len != param_len + 8)
-		return -EINVAL;
-	if (len != SHA256_DIGEST_SIZE + 2)
-		return -EINVAL;
+	if (memcmp(resp_name, &buf->data[offset_r], sizeof(resp_name)) != 0) {
+		dev_err(&chip->dev, "primary key name comparison failed\n");
+		goto err_inval;
+	}
 
 #ifdef CONFIG_TCG_TPM2_HMAC
-	if (memcmp(chip->null_key_name, &buf->data[offset_r],
-		   SHA256_DIGEST_SIZE + 2) != 0) {
-		dev_err(&chip->dev, "NULL Seed name comparison failed\n");
-		return -EINVAL;
+	if (hierarchy == TPM2_RH_NULL) {
+		if (name == chip->null_key_name) {
+			memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
+			memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
+		} else if (memcmp(chip->null_key_name, resp_name,
+				  sizeof(resp_name)) != 0) {
+			dev_err(&chip->dev,
+				"NULL Seed name comparison failed\n");
+			goto err_inval;
+		}
 	}
 #endif
 
+	if (name)
+		memcpy(name, resp_name, sizeof(resp_name));
+
+	if (handle)
+		*handle = keyhandle;
+	else
+		tpm2_flush_context(chip, keyhandle);
+
 	return 0;
+
+err_inval:
+	rc = -EINVAL;
+err:
+	tpm2_flush_context(chip, keyhandle);
+	return rc;
 }
 
 /**
@@ -1470,7 +1473,7 @@ int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy, u32 *handle,
 	tpm_buf_append_u32(buf, 0);
 
 	rc = tpm_transmit_cmd(chip, buf, 0,
-			      "attempting to create NULL primary");
+			      "attempting to create primary key");
 
 	if (rc == TPM2_RC_SUCCESS)
 		rc = tpm2_parse_create_primary(chip, buf, handle, hierarchy,
-- 
2.47.3


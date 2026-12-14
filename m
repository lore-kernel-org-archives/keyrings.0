Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214666;
	b=sdGKjjIKjYXt8QtnMDNd6fI9SNMIDKkcnw6QTUwWARmoyRRW2RPbbK0Dm2rwDkXBOl+0
	 Udy3yso2eHwpSHK1azAekPE7TsMNjqLsPFUyAUce1uCcBQYPq+qRcIczDDE+HhR4G72ja
	 th7NMoIGJKZK4sZlHZ/tOPznA19dpUmkyc6aZpGR4i/3KWIS425HmFLqC4TJSbpC1oc6+
	 jX9sZ8do7SJ5wkRuqnNEGps/4F6F2T/ml/tbHj7piw8eUS4zJCBKkul4fcKf057riLj9O
	 N2JkQlpQIWjVLBA2hDS0vNmWdCt0c2me4j53oR7BpHGpZlXyo7afV3yNhiAG0oCToJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=frM13q19F8fWo0v16DfhPaIThF32fL+VJtDften40tc=;
	b=Dquj4LGkWvKMzzke9gnT9lnV00Kf1JTlmyQtCCWyU7Uh06aa//NFuxG9c4TDOzurhAkr
	 7rA0TqRFBhNaBaTHs+93dr9Eoi3gdiiJLAFC9ZI+30CmnsBHSv9PLFIuQ357Wldq9wk77
	 gVPKxFQUt7Qf/Drir4TMtfCszYYcURnZmR5o7P7ZvnXOGJicklJYDfYRnKQAaoI+qOEuk
	 e1utOmsZHjmalVhgfKCrDzxkeyzM85AcBxj/vOYuUNGykCAd4la5JZBaL4VdaHoNztn/z
	 +flWbF1xysRaWBzRyJ85KsNdAT3ejFFSb1x1XliEusUoKM/z496O4P2FTQOHsR7sWEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzqQ6dLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 285A960A6F5A;
	Mon, 14 Dec 2026 02:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzqQ6dLI
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 39C801F01D5F;
	Mon, 14 Dec 2026 02:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214665;
	bh=frM13q19F8fWo0v16DfhPaIThF32fL+VJtDften40tc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AzqQ6dLIob1vaJdcLrm13DWeApE3xy5f5nCMSJIr98HcRftfOgvSqcbTBo6Mnrbpk
	 lseM1jA9dWyRw9ACujJHTkEFG2bwRsi6M3Tzx3WpA/v2aqOfpgN4RHKAl3/3ipDURW
	 kV0tQfBaWa0FodOPeq25E/TN37o4W7os3bGZk7k1C4uJ6W5KtuMAGZQ2u5umYanWVU
	 kCI/sXnU+s5uZ6Ve1MDTBJBiFOHpOPpBqhn5GfsQ0d81qibQU0rwhLJ8pYCEi6tta8
	 cUGTGdqfPOJWe+UQqNrfNI1i2Wq4zY/ZqKMYUKiw4rXAXf3wBdmZrAtWM4jkxIKuMJ
	 VMsQbB9o0Vbxg==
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
Subject: [PATCH v2 19/32] KEYS: trusted: Resolve TPMKey hierarchy parents
Date: Mon, 14 Dec 2026 04:14:06 +0200
Message-ID: <20261214021420.1799762-20-jarkko@kernel.org>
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

A sealed TPMKey can name a hierarchy rather than a loaded parent.
Create the H-2 primary for owner, endorsement and platform parents
and flush it after use. Reuse an existing parent otherwise.

Parent resolution is derived from github.com/jarkkojs/tpm2-library.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/tpm_command.h               |  3 +
 security/keys/trusted-keys/trusted_tpm2.c | 82 +++++++++++++++++++----
 2 files changed, 71 insertions(+), 14 deletions(-)

diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 4bb94c3ba5bd..1e62fcd9a340 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -267,8 +267,11 @@ enum tpm2_cc_attrs {
 };
 
 enum tpm2_permanent_handles {
+	TPM2_RH_OWNER		= 0x40000001,
 	TPM2_RH_NULL		= 0x40000007,
 	TPM2_RS_PW		= 0x40000009,
+	TPM2_RH_ENDORSEMENT	= 0x4000000B,
+	TPM2_RH_PLATFORM	= 0x4000000C,
 };
 
 /* Most Significant Octet for key types  */
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index cca18505cfca..69d31be1a71b 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -246,6 +246,45 @@ int tpm2_key_priv(void *context, size_t hdrlen,
 	return 0;
 }
 
+/**
+ * tpm2_load_parent() - Resolve a parent handle for TPM 2.0 child operations
+ *
+ * @chip:	TPM chip to use
+ * @parent:	persistent/volatile object handle or hierarchy handle
+ * @handle:	returned usable parent handle
+ * @name:	buffer populated with the parent handle name
+ * @name_size:	returned byte length of @name
+ *
+ * Return: 1 if a temporary primary was created, 0 if an existing parent was
+ * used, or -errno on failure.
+ */
+static int tpm2_load_parent(struct tpm_chip *chip, u32 parent, u32 *handle,
+			    u8 *name, u16 *name_size)
+{
+	int rc;
+
+	if (tpm2_handle_mso(parent) != TPM2_MSO_PERMANENT) {
+		*handle = parent;
+		rc = tpm2_read_public(chip, parent, name);
+		if (rc < 0)
+			return rc;
+		*name_size = rc;
+		return 0;
+	}
+
+	if (parent != TPM2_RH_OWNER &&
+	    parent != TPM2_RH_ENDORSEMENT &&
+	    parent != TPM2_RH_PLATFORM)
+		return -EINVAL;
+
+	rc = tpm2_create_primary(chip, parent, handle, name);
+	if (rc)
+		return tpm_ret_to_err(rc);
+
+	*name_size = TPM2_NULL_NAME_SIZE;
+	return 1;
+}
+
 /**
  * tpm2_seal_trusted() - seal the payload of a trusted key
  *
@@ -265,6 +304,8 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	struct tpm_buf *buf __free(kfree) = NULL;
 	struct tpm_buf *sized __free(kfree) = NULL;
 	u16 parent_name_size;
+	u32 parent_handle;
+	bool flush_parent;
 	int blob_len = 0;
 	u32 size;
 	int hash;
@@ -282,21 +323,22 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
-	rc = tpm2_read_public(chip, private->keyhandle, parent_name);
+	rc = tpm2_load_parent(chip, private->keyhandle, &parent_handle,
+			      parent_name, &parent_name_size);
 	if (rc < 0)
 		goto out_put;
 
-	parent_name_size = rc;
+	flush_parent = rc > 0;
 
 	rc = tpm2_start_auth_session(chip);
 	if (rc)
-		goto out_put;
+		goto out_parent;
 
 	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
 	if (!buf) {
 		rc = -ENOMEM;
 		tpm2_end_auth_session(chip);
-		goto out_put;
+		goto out_parent;
 	}
 
 	tpm_buf_init(buf, TPM_BUFSIZE);
@@ -306,12 +348,12 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (!sized) {
 		rc = -ENOMEM;
 		tpm2_end_auth_session(chip);
-		goto out_put;
+		goto out_parent;
 	}
 
 	tpm_buf_init_sized(sized, TPM_BUFSIZE);
 
-	rc = tpm_buf_append_name(chip, buf, private->keyhandle, parent_name,
+	rc = tpm_buf_append_name(chip, buf, parent_handle, parent_name,
 				 parent_name_size);
 	if (rc)
 		goto out;
@@ -391,6 +433,9 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (!rc)
 		payload->blob_len = blob_len;
 
+out_parent:
+	if (flush_parent)
+		tpm2_flush_context(chip, parent_handle);
 out_put:
 	tpm_put_ops(chip);
 	return tpm_ret_to_err(rc);
@@ -422,6 +467,8 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	unsigned int private_len;
 	unsigned int public_len;
 	unsigned int blob_len;
+	u32 parent_handle;
+	bool flush_parent;
 	u8 *blob, *pub;
 	int rc;
 	u32 attrs;
@@ -477,29 +524,31 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (blob_len > payload->blob_len)
 		return -E2BIG;
 
-	rc = tpm2_read_public(chip, private->keyhandle, parent_name);
+	rc = tpm2_load_parent(chip, private->keyhandle, &parent_handle,
+			      parent_name, &parent_name_size);
 	if (rc < 0)
 		return rc;
 
-	parent_name_size = rc;
+	flush_parent = rc > 0;
 
 	rc = tpm2_start_auth_session(chip);
 	if (rc)
-		return rc;
+		goto out;
 
 	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
 	if (!buf) {
 		tpm2_end_auth_session(chip);
-		return -ENOMEM;
+		rc = -ENOMEM;
+		goto out;
 	}
 
 	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
 
-	rc = tpm_buf_append_name(chip, buf, private->keyhandle, parent_name,
+	rc = tpm_buf_append_name(chip, buf, parent_handle, parent_name,
 				 parent_name_size);
 	if (rc)
-		return rc;
+		goto out;
 
 	tpm_buf_append_hmac_session(chip, buf, 0, private->keyauth,
 				    TPM_DIGEST_SIZE);
@@ -508,12 +557,13 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 
 	if (buf->flags & TPM_BUF_INVALID) {
 		tpm2_end_auth_session(chip);
-		return -E2BIG;
+		rc = -E2BIG;
+		goto out;
 	}
 
 	rc = tpm_buf_fill_hmac_session(chip, buf);
 	if (rc)
-		return rc;
+		goto out;
 
 	rc = tpm_transmit_cmd(chip, buf, 4, "loading blob");
 	rc = tpm_buf_check_hmac_response(chip, buf, rc);
@@ -521,6 +571,10 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 		*blob_handle = be32_to_cpup(
 			(__be32 *)&buf->data[TPM_HEADER_SIZE]);
 
+out:
+	if (flush_parent)
+		tpm2_flush_context(chip, parent_handle);
+
 	return tpm_ret_to_err(rc);
 }
 
-- 
2.47.3


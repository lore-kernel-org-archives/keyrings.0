Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214688;
	b=LMjqPsmdmDM+DNtX4cp0spp7tQV5mQMMP1qz4r91jo4pr8pAj0/m6EGD7VqJPwxdj1nX
	 DNaIKG2/qnM8vfs9nzEyZ0M13lP9vMAsbSSuxqNWiXLHztBmTc1KuskIxefIylqoTf1ZL
	 VC+Yg2QaFs10aXtRgiqCJ/4VHYzPe5dRX89H//F/Rij32CVs6ydo1gZNGOoWUzxMzYhpd
	 Tgw3O9HV5W8OhujuipM8MBKRG00lXNjMf8FbwHpQQmWnz/jDr2pLYAeSBDFQaeR4nwLO6
	 AuUaGPFXhVVhzjuVgrXcGxioSadkkbPcz8Qbhl6iwpZoNIfqSMgLQ73SDBAkJJ399ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V6vhK86VLXGLNQUcNs0DK+rRG9FQnEIOjsurfxvAiN8=;
	b=vFYuyiQsiihYMwElysqsrGrkkiBZrjyO8nkvZHh6bqewFZ62SRqONvO9LORvIlqW+MGE
	 LTMjOTWRIS8Pe20YJdGD6LJoSPl89cg8DA78yPbtTh26nG2Kf3n6Z7ot3wojCPyIg6/ZF
	 6KEx/tJRfM8FbwNLuibp37p79W0pXS1+UOYFFx0rkIXdUjHZJeyIYtDsh5lS82thXWQEm
	 X/Qmmied8Ubq2PLb+tj7woqWicmHI6MJ2eVSsXw+gZX9xlQsmQQ2shHZTSD23qfbu0JAo
	 Rw5nxSvhi+CgzvngHj6mFWFY93kuNNou69Adr3wT6qKlBp84gVpySoQc2jeZ+RXQXiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7lCKkh1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A4564606A6B5;
	Mon, 14 Dec 2026 02:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7lCKkh1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B07B91F00936;
	Mon, 14 Dec 2026 02:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214688;
	bh=V6vhK86VLXGLNQUcNs0DK+rRG9FQnEIOjsurfxvAiN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W7lCKkh1oKfGpmNoWGKwTfXQ59HpUGjdrkBW1udu1izPQi+Gy7Db6hFkKSNRTv2eD
	 9yZHcvGwn0Xn+YLtd/KX0V7RI++PkaVfXgrAuWo8Mk4Ga6QO6Gsuc6EOh9NYcwSJ4o
	 5qk77+83tgttd+P44MykPCfhiEKpkCMDuXGu+8UWscgqLdNH+ViQMzuY+iaSNKnU0m
	 sUAwwiEkLqVeyt8bxKknho981iOxafj48IV/c/JW+M6dqLlEWdtxEtFkUpplS5J7+5
	 PFwITtbsqce5dDO4TW3FjhWZZUJlc1EigxvGFcy5bT5NRyWrL3sFmBTo0YWp0gNvH8
	 1ylY9kwDlgkJw==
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
Subject: [PATCH v2 25/32] KEYS: trusted: Decode TPMKey blobs before taking TPM operations
Date: Mon, 14 Dec 2026 04:14:12 +0200
Message-ID: <20261214021420.1799762-26-jarkko@kernel.org>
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

The TPMKey decoder does not need the chip. Move decoding and format
selection out of tpm2_load_cmd() so policy verification runs before
tpm_try_get_ops(). Keep the decoded buffer alive across load and
unseal and pass the marshalled blob to tpm2_load_cmd().

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 49 ++++++++++-------------
 1 file changed, 21 insertions(+), 28 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index bbfb2923764c..5783c362c746 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -667,6 +667,8 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
  * @chip: TPM chip to use
  * @payload: the key data in clear and encrypted form
  * @options: authentication values and other options
+ * @blob: marshalled TPM2B_PRIVATE and TPM2B_PUBLIC
+ * @blob_len: length of the marshalled blob
  * @blob_handle: returned blob handle
  *
  * Return: 0 on success.
@@ -677,38 +679,20 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 static int tpm2_load_cmd(struct tpm_chip *chip,
 			 struct trusted_key_payload *payload,
 			 struct trusted_key_options *options,
-			 u32 *blob_handle)
+			 const u8 *blob, unsigned int blob_len, u32 *blob_handle)
 {
-	u8 *blob_ref __free(kfree) = NULL;
 	struct trusted_key_tpm *private = options->private;
 	u8 parent_name[TPM2_MAX_NAME_SIZE];
 	struct tpm_buf *buf __free(kfree) = NULL;
 	u16 parent_name_size;
 	unsigned int private_len;
 	unsigned int public_len;
-	unsigned int blob_len;
 	u32 parent_handle;
 	bool flush_parent;
-	u8 *blob, *pub;
+	const u8 *pub;
 	int rc;
 	u32 attrs;
 
-	rc = tpm2_key_decode(payload, options, &blob, &blob_len);
-	if (rc) {
-		if (rc != -EBADMSG ||
-		    (payload->blob_len &&
-		     payload->blob[0] == (ASN1_CONS_BIT | ASN1_SEQ)))
-			return rc;
-
-		/* old form */
-		blob = payload->blob;
-		blob_len = payload->blob_len;
-		payload->old_format = 1;
-	} else {
-		/* Bind for cleanup: */
-		blob_ref = blob;
-	}
-
 	/* new format carries keyhandle but old format doesn't */
 	if (!private->keyhandle)
 		return -EINVAL;
@@ -926,21 +910,30 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
 			struct trusted_key_payload *payload,
 			struct trusted_key_options *options)
 {
+	u8 *decoded __free(kfree) = NULL;
+	const u8 *blob = payload->blob;
+	unsigned int blob_len = payload->blob_len;
 	u32 blob_handle;
 	int rc;
 
+	if (blob_len && blob[0] == (ASN1_CONS_BIT | ASN1_SEQ)) {
+		rc = tpm2_key_decode(payload, options, &decoded, &blob_len);
+		if (rc)
+			return rc;
+		blob = decoded;
+	} else {
+		payload->old_format = 1;
+	}
+
 	rc = tpm_try_get_ops(chip);
 	if (rc)
 		return rc;
 
-	rc = tpm2_load_cmd(chip, payload, options, &blob_handle);
-	if (rc)
-		goto out;
-
-	rc = tpm2_unseal_cmd(chip, payload, options, blob_handle);
-	tpm2_flush_context(chip, blob_handle);
-
-out:
+	rc = tpm2_load_cmd(chip, payload, options, blob, blob_len, &blob_handle);
+	if (!rc) {
+		rc = tpm2_unseal_cmd(chip, payload, options, blob_handle);
+		tpm2_flush_context(chip, blob_handle);
+	}
 	tpm_put_ops(chip);
 	return tpm_ret_to_err(rc);
 }
-- 
2.47.3


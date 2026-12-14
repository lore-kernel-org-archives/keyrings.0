Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214692;
	b=HjuTXLD1G21A62j12cV4Ob8h+gVVqUJtCBgdwT42IVm4QGQIj6CfgrlAuobKhcS7Ik0L
	 mZ4e7aMMVz4o0XhFb0gNLhxEYtdU2D8Z6+AZqcmwHHjpPievcWre7o49OsGofIgD2bJGd
	 QpyKcCfgtumqGAfRd6kwMXUo9QEb/Y/ltIUb+s/e95wEKGwACOEH5KcCt1RNngrCKAJr/
	 onaNfzhpYhqcVfCS9h05NnlscRf7kJ6buGkEtBvwbZ6SAERJ8lXtltqDrqHxMsKOlGVNn
	 OlZ42iPglLuDZqnL82p+csqUaixKYfQgqXaXDRR5DbrgAHCs+pcVFcLtBmP1HzwM0Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HWZ9lzDANz+FoR6R4o/E/qsYFVFe7TL5oclYZdaBkZY=;
	b=Bi5YYJ4j5pbx4qH4yMcgl3F0L60DUJ1Gi+gMWIYeaAhQvpuND7pRYkRHshdkk+lDiq6o
	 t/4nXMNprjjr3wk7Lfp9wTnNKV7ooDhjzY3c5t9aIv7n4ElPunMddT+bqbQFu7Nsn2pvQ
	 UlsNFw1FNClcnOaNxibJpwGekv7wzugzQ5rfv9kC14CkOAOCtzve/U+HCH7RkLcn9UqOm
	 9T9NBIkqg0mdHg0xTGYHMk3m1E/N+qJetlPufjCVb6XFck/HbMaEVqfK++SStcyQIQS4U
	 SiP1ojAHIKuBWpLA7NTNYXheX7ingioszqE5+g5BjvxSgwzXTnzZqqXWZL61CRikl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq2lOuTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3382F606A6B2;
	Mon, 14 Dec 2026 02:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq2lOuTD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 757481F01569;
	Mon, 14 Dec 2026 02:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214692;
	bh=HWZ9lzDANz+FoR6R4o/E/qsYFVFe7TL5oclYZdaBkZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bq2lOuTDZhbKKhCR7XnM2yHnm2jtwEevRrcfCJFjes8+mbw/qsuODY2zN3kjvfI64
	 8AhkEQh1qlqofUD1xB5/04Pa3UlHfEatUCfvleIX1p7QZdped+xmFFfMWNxj7ka1BB
	 cpo0+tswqEBRDWOpRrM5hEWX07xVLJhTnMGZa02IeKD47+9aLVxI41/65lZ0VCNQcv
	 9UoTGdsvkTySsrwCtBwaIXh8QDjfNOqnc6sxOd95ayYiOxaQjCd1tgDbMnbRCG7o3Y
	 NhtyaY5MCmsVCgNxVqEEpp7bIvEoya4xpx9D5+CzSCRACg97PrW7d1ybwECmBnQcy/
	 BvR7LOs0SLLrQ==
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
Subject: [PATCH v2 26/32] KEYS: trusted: Validate the TPM2_Unseal response parameter area
Date: Mon, 14 Dec 2026 04:14:13 +0200
Message-ID: <20261214021420.1799762-27-jarkko@kernel.org>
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

The unseal path reads the data length at a fixed offset without
checking the response tag or parameter size. Use the fallible buffer
readers and require the parameter area to contain exactly one sized
payload. Strip the legacy migratable flag before copying the data
and clear the response buffer on release.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 58 +++++++++++------------
 1 file changed, 28 insertions(+), 30 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 5783c362c746..288e14a38c69 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -800,10 +800,12 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			   u32 blob_handle)
 {
 	struct trusted_key_tpm *private = options->private;
+	struct tpm_buf *buf;
+	unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
-	struct tpm_buf *buf __free(kfree) = NULL;
-	unsigned int data_len;
-	u16 blob_name_size = 0;
+	off_t offset = TPM_HEADER_SIZE;
+	u16 blob_name_size = 0, data_len;
+	u32 param_len;
 	u8 *data;
 	int rc;
 
@@ -830,7 +832,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	rc = tpm_buf_append_name(chip, buf, blob_handle, blob_name,
 				 blob_name_size);
 	if (rc)
-		return rc;
+		goto out_free;
 
 	if (!private->policyhandle) {
 		tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
@@ -862,38 +864,34 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 
 	rc = tpm_buf_fill_hmac_session(chip, buf);
 	if (rc)
-		return rc;
+		goto out_free;
 
 	rc = tpm_transmit_cmd(chip, buf, 6, "unsealing");
 	rc = tpm_buf_check_hmac_response(chip, buf, rc);
+	if (rc)
+		goto out_free;
+
+	if (get_unaligned_be16(buf->data) != TPM2_ST_SESSIONS ||
+	    !tpm_buf_read_u32(buf, &offset, &param_len) ||
+	    !tpm_buf_read_u16(buf, &offset, &data_len) ||
+	    data_len < min_len || data_len > MAX_KEY_SIZE ||
+	    param_len != sizeof(data_len) + data_len ||
+	    offset + data_len > tpm_buf_length(buf)) {
+		rc = -EFAULT;
+		goto out_free;
+	}
 
-	if (!rc) {
-		unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
-
-		data_len = be16_to_cpup(
-			(__be16 *)&buf->data[TPM_HEADER_SIZE + 4]);
-		if (data_len < min_len || data_len > MAX_KEY_SIZE)
-			return -EFAULT;
-
-		if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 6 + data_len)
-			return -EFAULT;
-		data = &buf->data[TPM_HEADER_SIZE + 6];
-
-		if (payload->old_format) {
-			/* migratable flag is at the end of the key */
-			memcpy(payload->key, data, data_len - 1);
-			payload->key_len = data_len - 1;
-			payload->migratable = data[data_len - 1];
-		} else {
-			/*
-			 * migratable flag already collected from key
-			 * attributes
-			 */
-			memcpy(payload->key, data, data_len);
-			payload->key_len = data_len;
-		}
+	data = &buf->data[offset];
+	if (payload->old_format) {
+		/* The migratable flag is at the end of the legacy payload. */
+		data_len--;
+		payload->migratable = data[data_len];
 	}
+	memcpy(payload->key, data, data_len);
+	payload->key_len = data_len;
 
+out_free:
+	kfree_sensitive(buf);
 	return tpm_ret_to_err(rc);
 }
 
-- 
2.47.3


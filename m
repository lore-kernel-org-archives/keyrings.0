Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214647;
	b=WhwGn6ZunUmrz6bq5h20+mxHa7gg2sIgr9npUAwrD8NCi6F4OcQyoXCVUDMXmBwcBu1L
	 fh5xp/AauUGtz3OWjTOaSh99FqnXSSs9i/FuKW6P8S4Z1mEapE3k2JMUwCSpADLAI65FT
	 PDVKf+N66lFDj1Ehd5OEUgV9AIKZxN9oROpX9aW45YJ9TwVDDE8MvOX0PszGNkL6k2+X5
	 2AenJ1OLSeVsMDhxLcyY32vCWatl+UcAvQp5AadyqW58lUEwZqVltJG6e9ByvjE7w/IPg
	 VMhlXlLtRXHF7t5Ax/DHKvG6OocGbpMQ2zlXMzHGtQNfbjivbQ0lZCKpi6s3Ob/Mh2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214647;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2aJJReazebVwb7vFxbvW+8fylRX9kPcJSMQF6dXOI5I=;
	b=oAqc6luGGy0nD9g9RQ8epkhx+3bAE6Sp9f92jQvCmv3bchFWtI9invF4trWW2A0msoHE
	 2N9vfjOhozf91vWN7hBTj7FZabBTBkB5eoM8hUkd4QVTjiUGomxb7Ja90eJLGWzcG6X7O
	 zaWwcA2HgTp4XPA+oK041jpOSTzzxTZ7OfXXcKZLurN/kv2MWtSmqXHYoFp9v8YmAhC+q
	 0wMIUd+mKajxqzhpUTeVhsVAL654u4qwj8g17yKb4P6M6jee4bdH/lIwGY+ThN4uEB8l0
	 ljxRdL/0GWjFcuTxtgbYqmfMqJcitQlMBEuOvbb2C4PGe5mZyMHKe9HkeVqlj2a5IXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBL+Q6FH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2554C606A31D;
	Mon, 14 Dec 2026 02:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBL+Q6FH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1D1C11F01566;
	Mon, 14 Dec 2026 02:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214646;
	bh=2aJJReazebVwb7vFxbvW+8fylRX9kPcJSMQF6dXOI5I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XBL+Q6FHyQxJrv6B8hrX4vI+GOpDsYITTaoHDxViY143D02NYF72/TP9/f6RrdbUe
	 Gs2DxaQoMALmzkIx/F+dhMwBlBbiySxartOosQu4gBh1C2MzcprZwu7+Y+mJ8tnGkQ
	 bKVmJjDwLj1b2se619te8N90cPHEa9trTx5XRRvVMeLsWPfTcbkIwMaugt7pyxsq5h
	 12y3e2XmIBsgHP2sK2OElG3P4pfAjpAK0nuph3P/uzjo2IwzAbNilcByX7TRP4Ggkh
	 Al5F5GRevwsxzjnwyfx3JNkSUhmt7jMQ+7aytYisuvR5nAeLgHxbvyZXGSKiPlq3zZ
	 4C5aSNa8TBHKw==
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
Subject: [PATCH v2 14/32] KEYS: trusted: Accept short TPMKey unseal payloads
Date: Mon, 14 Dec 2026 04:14:01 +0200
Message-ID: <20261214021420.1799762-15-jarkko@kernel.org>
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

The 32-byte minimum for generating a trusted key also gets applied to
plaintext returned by TPM2_Unseal. The ASN.1 TPMKey sealed-data format
allows shorter payloads, so the TPM can unseal a valid blob that the
kernel then rejects. The length in question is the unsealed plaintext,
not the size of the ASN.1 blob.

For example, with an empty-auth persistent storage parent at 0x81000042:

  tpm2sh seal 81000042 sha256 --data 01020304 -O short.pem
  tpm2sh load --kernel short-key -I short.pem 81000042

Before the change, sealing succeeds but loading fails with "Bad address"
(EFAULT) after the TPM returns the four bytes. After the change, loading
succeeds and tpm2sh prints the trusted key's serial number.

Accept 1 to 128 bytes when unsealing an ASN.1 TPMKey. Keep the existing
minimum for legacy blobs and for generating trusted keys.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 1da14798b4f4..0726d1e043f3 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -490,8 +490,8 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	struct trusted_key_tpm *private = options->private;
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
 	struct tpm_buf *buf __free(kfree) = NULL;
+	unsigned int data_len;
 	u16 blob_name_size;
-	u16 data_len;
 	u8 *data;
 	int rc;
 
@@ -555,9 +555,11 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	rc = tpm_buf_check_hmac_response(chip, buf, rc);
 
 	if (!rc) {
+		unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
+
 		data_len = be16_to_cpup(
 			(__be16 *)&buf->data[TPM_HEADER_SIZE + 4]);
-		if (data_len < MIN_KEY_SIZE ||  data_len > MAX_KEY_SIZE)
+		if (data_len < min_len || data_len > MAX_KEY_SIZE)
 			return -EFAULT;
 
 		if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 6 + data_len)
-- 
2.47.3


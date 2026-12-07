Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661398;
	b=mDRlOmFLGedOMjYP5UagfHvrc7LptkVZvXV1l+RORnQqiYhXxTtii4VhuPPigiC4fzSY
	 gtjpmZvHHE6ATs7yWk0H61B8gBsi12ahv9Vei3wWS+zE47OZtFXw8HpO92mcJ0GGeRhwr
	 zgztNEORlg/ODq1c+G0BN2E6Xx5hVPDLp0zyQOCwM3YF8qxY8v0/qYcofvFb5/zZcnZHR
	 BTkb5boJHM+sBD9VIPVB6umK4NWx2qqwaZ+RuKUOHCpttHhp/n2E16BuqzBjm1oW5Ltk7
	 jztuUcHQE9X4aMqE9BlbwXDAG/9Kr8m5y6kyCiDxOyjjD26WO5xImmLlEJd+UOiBs0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=avxUhDvdwOUNlyBITncxZja7kwu9mKJvPd8ibqIILxA=;
	b=Q8sGfugXdVRW5/vCtihiUsHZEHOHXzU5rRV/13qg2YovirCaSRungzT/GsVuMp7jF2H/
	 7Kav67YKCCyvvnixalsSPAaVZJUzXwIcIvBkpn7zHKXVzHtqP9frxPb8fzB8izsNOeE2Q
	 xddU4eA6/GTmeKkbpaP83ZPLkeUr2pUMwczudkRbke/d1cbnFeRxyXs2QUPzZQL5nBavp
	 HGIxJVSXmX11GtZDSgUz+fhwkzgN3PFmZ+sXbQGrgPoJtIxNv6vngdNUrCBssGkjhaZoU
	 HquVYGdkgX3jCPiQeZc5KX3HuejdnULPg1QCpB0KfcT9t5tO3GwSn42EvNssQRMvflg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAil5k3n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3A1B1606A681;
	Mon,  7 Dec 2026 16:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAil5k3n
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 686751F00936;
	Mon,  7 Dec 2026 16:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661398;
	bh=avxUhDvdwOUNlyBITncxZja7kwu9mKJvPd8ibqIILxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VAil5k3n9CUoqdopMOm30sKgNGxIDMhMdBAsYphC+nVXtcAc6EMzuiHa3yU8p5mXw
	 3IeMLogUGz4BXG5nviBs+M9YfjvUFThE99KihkkZQ/AMnXGFNDho5PJz19NoLnYYew
	 d+0CHPqqLv2J2v+Oj6qA40lbzAlzhopbjVmXp6sAMd/5ucsYmUacp0vgSMtE00bWV3
	 GH77UxYEDJvv4W0A2/OEG/Jc4zlFeos2m/EJvj/eln0UVksc2p+R2mPRMhXNYYK9bB
	 rwGuGNqcDBwjpkp2KFVisGhicbf0cjOIGpxPXKqu1220+BXk8Mh9ZLwkgBycvLDQWP
	 Pgov1Uq7NoOWA==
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
Subject: [PATCH 07/14] KEYS: trusted: Accept short TPMKey unseal payloads
Date: Mon,  7 Dec 2026 18:35:47 +0200
Message-ID: <20261207163555.1045690-8-jarkko@kernel.org>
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
index e20e54203b83..6b4cd07176cb 100644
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


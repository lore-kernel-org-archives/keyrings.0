Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661387;
	b=UESW2ft+vfPf84MPTD/DopNGOXHUBOIvNgFo2O505T0GWoM/87I+obpXDgXA+x1bloqC
	 osxJJRl+OFINji9f+NDkkXElNBlhWGunmzO2T5N8LN710YolFXfRuUk/F0PCxo1CzMxY+
	 DFOZ8BmHSB5HJFlCm4DhiE3M+KUKypIXMiGYo6ZcDJL7kiX75tLNl+eBBgPncUmdCsOA2
	 HJ3UHmBFYSpYspdh6ZFa+OXcRs8oG6Ekc/HAkehrZr+7Qd0mP6rIq/yAZ7thNIHW08nCK
	 nRPVnBd5FzTg3SWnofnVklAMqbiIttAI8gyFRy8q3EFthIAhPeENWiX8jq5+KNVX8QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ckJKF95/oQtqNhFPVFlEGqDFM5F8CpGFh4qi3pk2QRc=;
	b=4MetraKjTxHX690edYJ3KBKlHYbi3KXe89bWSrmHJb/mdYNfgw6dsEagK5qoaKJb8K8g
	 bi0fah9cOUuYC8/YwlRDq4cETyoBhf3Zg7nhyzNij+eLBwoeCo6ZFCaFWg3un7JSqHtK0
	 1JgJsMclGhvDvDKEKc1aFD/P7USCbBCAQCbXqzzAU+p62rndhw6U3tjgcZMjX7a8qyLWq
	 zUA/E2LMwAlsf6vPPKkY9cWPW+0R8ROSfEkiAVrjG0J6sz8isc61o9T/36xH/8LkwH4kM
	 U/5o2tUfQevFBIHYGKNjYYtixtGWGm2/7R+eQGAiMAAXLXn48A8mvLgA5tNo6K5eKtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jz9DXjpa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2DBAD606A33A;
	Mon,  7 Dec 2026 16:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jz9DXjpa
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 17B231F00A11;
	Mon,  7 Dec 2026 16:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661386;
	bh=ckJKF95/oQtqNhFPVFlEGqDFM5F8CpGFh4qi3pk2QRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jz9DXjpaDTW9HryDvX4xvB9C1ucLJBCHrXMgLV3zkekCe8gvwk8pZzDQgsg8WKKC4
	 ANJC8m0hIKWpEdRC+pgjh305kmnp+wDE8IC1hdxpkiLj12nQQ6TO8eL7N9XnD9j+kY
	 TnB/a9O3/XI9ThVnTRr4gmCo5ONrUZf5WS0FHQt2IHQnZxxaZtLZEO5cSOATT9aYIE
	 2Zhoe+UP6SuaeAyBQH/jXLdGmWOeMr+I3J7leglz4E+ikchUdiS4ET8qQ4nmCDbaa2
	 SEO8ij7T2eaioGwKuqZ0rBge/rX1c75Zr0cD2txoGpAghFEdq2h4A40B3ZPxi5YTY4
	 tn3YXeviX585Q==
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
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH 04/14] KEYS: trusted: Remove dead branch from tpm2_unseal_cmd
Date: Mon,  7 Dec 2026 18:35:44 +0200
Message-ID: <20261207163555.1045690-5-jarkko@kernel.org>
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

TPM2_Unseal requires TPM2_ST_SESSIONS, and tpm2_unseal_cmd() always does
set up either password or HMAC session.

Remove the branch in tpm2_unseal_cmd() conditionally setting
TPM2_ST_NO_SESSIONS. It is faulty but luckily it is never exercised at
run-time, and thus does not cause regressions.

Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 2f7c8e571522..32d90a1f8357 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -470,10 +470,8 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			   u32 blob_handle)
 {
 	struct trusted_key_tpm *private = options->private;
-	struct tpm_header *head;
 	struct tpm_buf *buf __free(kfree) = NULL;
 	u16 data_len;
-	int offset;
 	u8 *data;
 	int rc;
 
@@ -517,15 +515,9 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		tpm_buf_append_u16(buf, private->blobauth_len);
 		tpm_buf_append(buf, private->blobauth, private->blobauth_len);
 
-		if (tpm2_chip_auth(chip)) {
+		if (tpm2_chip_auth(chip))
 			tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
 						    NULL, 0);
-		} else  {
-			offset = buf->handles * 4 + TPM_HEADER_SIZE;
-			head = (struct tpm_header *)buf->data;
-			if (tpm_buf_length(buf) == offset)
-				head->tag = cpu_to_be16(TPM2_ST_NO_SESSIONS);
-		}
 	}
 
 	rc = tpm_buf_fill_hmac_session(chip, buf);
-- 
2.47.3


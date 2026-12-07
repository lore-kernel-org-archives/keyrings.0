Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661375;
	b=Jm/fN7Ga3oGvA5I+CJ0EoG4AK6CQk1ymWxPEbW2qc9YSAZgi9Sffr9cnlzElj1Wlo0j0
	 AImsoxozWuZG9VOqHy65bnABWGkl3pgTlnchNmJeIrkBDPnWMx4NtfEgWIj+Cs99Cqglq
	 zyt0eHI5anQ+NQ7sfFv5S8aurMFCm9JrQzpmrJm3Eyn/94NMxlj6lTLSRmHxgXR2DkGsg
	 O9B/CkuqYYL5dtxkjuDIsZSkrFul0/gfNBFE3y+JC4bTpEqeG5+NZxOD8tgkEfZ/dYKKj
	 jh5mQxJKcOirLcPgbfWhV0R+9BZr7qzWva9+qQOZWh2dufzjtAf39n8mrV8Ds4yHhnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zznQ3eIIt4MXzH550xMn/VqtHsMWKy2RUWA2dY4XBXs=;
	b=NJyWlASFv07nNaV5ovdDCUcVOYhp1QUk1IM1shgi22HnCRrankTD+VSd/FV93u1IEo/i
	 Mh4g+rzPhKL5DkjFsB9conHWmAIdajRAxYIRHtT7hsxZu1nTOhta525MjBlYZh7L4dvW8
	 KHxjKSn0I4nIYKhNYigbbhpDNT43nLVcsUc5SqrFcFPndvGrD2qpuyTtdyECBMimbhnCQ
	 qbkwVgKx50fNB6ZZnFwZlOKLVeTsrUAm3MU22D/5Wuc2uwCKqsed/UgKWg6XGqTxcrxyu
	 EZbhlDsQ4b9Bwv4i8GjKudKU3lciBT6OXUxaxhBndNght7qtrOPXcoCpVtFCBAJsETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5C05X+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 85CD7606A680;
	Mon,  7 Dec 2026 16:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5C05X+3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 97C8E1F00936;
	Mon,  7 Dec 2026 16:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661375;
	bh=zznQ3eIIt4MXzH550xMn/VqtHsMWKy2RUWA2dY4XBXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b5C05X+38OF+QQRIR1bvc1tzeDsBV5oFm7FC/CQESLaEJl3e5lsf6LFcDgROeCteN
	 FBLBWa4Ehz2eWzUAJqRH4bG8aM88Kt5/PcucbrBdevciS0l5+BRTf0QaYxRXMMf7lW
	 HGc7P/Xqm+uohNyjBOt/fiMnWOdZvct3szcSWIJ4eMBxDitobFleUY/0Me2ihsqmvk
	 H6kc0Dvb1VjW96mBe4jfsIG94G/A/xK1YTCVIUjk/K5pmjjwYY4j3A76amv8U2jdMR
	 KChqqrKAmhGG85yEgR7XesSwxD7wmqCcA9dyojT9RcTrIilb0dJumwrgn0H3RQ/S6+
	 ccRL6Y3/zwdyg==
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
	stable@vger.kernel.org
Subject: [PATCH 01/14] KEYS: trusted: Validate public_len before reading key attributes
Date: Mon,  7 Dec 2026 18:35:41 +0200
Message-ID: <20261207163555.1045690-2-jarkko@kernel.org>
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

tpm2_load_cmd() reads the 32-bit objectAttributes field at pub + 4
without checking that public_len is at least 8 bytes. Reject blobs with
public_len < 8 before dereferencing pub + 4.

Cc: stable@vger.kernel.org
Fixes: e5fb5d2c5a03 ("security: keys: trusted: Make sealed key properly interoperable")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 30188a0ec676..621f8ffba17e 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -425,6 +425,9 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (private_len + 2 + public_len + 2 > blob_len)
 		return -E2BIG;
 
+	if (public_len < 8)
+		return -EINVAL;
+
 	pub = blob + 2 + private_len + 2;
 	/* key attributes are always at offset 4 */
 	attrs = get_unaligned_be32(pub + 4);
-- 
2.47.3


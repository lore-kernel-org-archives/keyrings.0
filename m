Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214706;
	b=xgcXcWPdB2tTMsNLwXtsEWv7ORKlhWc7BGl7b/ZtXj0FJo3W7xjnT8M/7b3NHVnCjchY
	 guqf/4z7JRQRlkDzZPdSAzKKZ0cPHE+PLw49fUV2bvVq/AxNdmiHi+ZNe/7HcM37+UKSf
	 K3qHi8Nq5ncIy3kH0cn+d9djLbD6E65I2Ex4snXJ5QYAsMcer5LpAcFk1v7h+SUmR+Q73
	 6vO03tonYGZT7NJP1akxoYI4qvSAkWjh2eZndMdir9Wwg0IaZ5nr1P1z0dtq3YYglciGJ
	 jxtiOOarWBfJ4CmMWiCLIaEGlRuaMX9ceTg/M0VdzrCv1FpUpoz+Yho8CUSNMBZWqUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214706;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l2agzRmeiAuAYhgWsbX/Hcf+udPabzXRitcj6yYievQ=;
	b=DXnvKQCTxPHlo4HpBiIM7l7EOS/21HHz3TR9rebAp5s4BsqPvLKQTYjbqkCpyyHd4j4V
	 pLARga3SJ8Thzf2JbAi5d32XHxcpEdpVbOSUwdCjz9l741D6vK/RBBivjNdvR6vd9zOYa
	 /MuRwIuqa6N5lDv/r7q8GCGpW8YNfjV2Cs2jHvcI8ShZ26xIV7+XgD0j8hnA8edYM2p/h
	 fpmblDtY6ZUFHYBL+h1DV2T3X8LRSHqzlwxPFmEhFjipx+/jGKXGFL6G+VtBVO+d8c0m3
	 /3dgwmmalhca23dXfT+TozQoeiUvWnKbuIEIO7tJEGegbhmho3ZQdcc3dUmC4NHAgzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXasIb2c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8C8FD60A260B;
	Mon, 14 Dec 2026 02:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXasIb2c
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E65521F01566;
	Mon, 14 Dec 2026 02:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214706;
	bh=l2agzRmeiAuAYhgWsbX/Hcf+udPabzXRitcj6yYievQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mXasIb2cCI1fkZMpTfyl2PrrycDb03kP2h1tMaVAfRXq+/L9Bj4NaD/3mN4mZWcXQ
	 EA5LlznpcW1tjEuxDj1dy0OyI8kdRyUhBPmKdg1N1WhfkU8wJz4tm3HU9pHcbqI7Iu
	 y91Ig8Tve1/KXcF/5mjLz5ed3FyhDp5tonWaTibR12+3Mv5Xf/Hg59vj+BB2laAIel
	 aXSnkZ5HqCrdYUXo0GqVMcdivDY3oW7J1SbZyh1Zpo0JPjZMiraulnrhHr8ATPwjP2
	 rbkJrLQnsW+33QAG9SX7wiovHnMuHE0JpKbyFaKYVfwBLpt/O+E8fdNwSfkg5IOeai
	 PT7VP/s/040ng==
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
Subject: [PATCH v2 30/32] docs: trusted-encrypted: Correct the TPMKey field descriptions
Date: Mon, 14 Dec 2026 04:14:17 +0200
Message-ID: <20261214021420.1799762-31-jarkko@kernel.org>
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

The public and private blob descriptions are reversed and omit the
size fields carried by the encoder. Describe the complete TPM2B values,
the accepted plaintext lengths and the role of emptyAuth.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 .../security/keys/trusted-encrypted.rst       | 21 ++++++-------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index ddff7c7c2582..b3c628c85465 100644
--- a/Documentation/security/keys/trusted-encrypted.rst
+++ b/Documentation/security/keys/trusted-encrypted.rst
@@ -579,17 +579,13 @@ available are::
                     RSA2048 or Elliptic Curve) which can be imported by a
                     TPM2_Import() operation.
 
-    2.23.133.10.1.5 TPM Sealed Data.  This is a set of data (up to 128
-                    bytes) which is sealed by the TPM.  It usually
-                    represents a symmetric key and must be unsealed before
-                    use.
+    2.23.133.10.1.5 TPM Sealed Data.  This holds 1 to 128 bytes of data
+                    which must be unsealed before use.
 
 The trusted key code only uses the TPM Sealed Data OID.
 
-emptyAuth is true if the key has well known authorization "".  If it
-is false or not present, the key requires an explicit authorization
-phrase.  This is used by most user space consumers to decide whether
-to prompt for a password.
+``emptyAuth`` is a hint to userspace about whether the object has an empty
+``authValue``. The kernel does not use it to authorize unseal.
 
 parent represents the parent key handle, either in the 0x81 MSO space,
 like 0x81000001 for the RSA primary storage key.  Userspace programmes
@@ -599,13 +595,8 @@ TCG defined template will be generated on the fly into a volatile
 object and used as the parent.  The current kernel code only supports
 the 0x81 MSO form.
 
-pubkey is the binary representation of TPM2B_PRIVATE excluding the
-initial TPM2B header, which can be reconstructed from the ASN.1 octet
-string length.
-
-privkey is the binary representation of TPM2B_PUBLIC excluding the
-initial TPM2B header which can be reconstructed from the ASN.1 octed
-string length.
+``pubkey`` and ``privkey`` contain the complete marshalled ``TPM2B_PUBLIC``
+and ``TPM2B_PRIVATE``, respectively, including each two-byte size field.
 
 DCP Blob Format
 ---------------
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214612;
	b=vpLV5eEA/3Bwe+nmgfOltRY7JgY2tQaY9TnxoJYk0x9VcnZzs7HvcoSnpXkuOgHAJCE6
	 UQ16QBq9HpW8EEnp0e9hiRnGZzrhwnEdLtCvTQzzZTmBaWiH+8mMip98F2hJdps8F6auV
	 /sk9zYvaFJiOGANJYEiIRApOj7Hl0dKJ24hWIGbHMgPrxaeRGLzLAvGBEN0g0BuJPng/D
	 HjPkw0d3ogPoyXXiyywZIri6vANTPWruLuyoohV7d+2xYOkPWMi4Sjpdu7PnuuC1Od6Eq
	 u9y4Sgh8LQO7qk+Zr/MOoeDAkZYwZeL7MkhbdSn+ak//4aq8sW4FY5423A2NqnLNEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vEBLHSdgnonjTu8TpIyfWXjM9jwQd3YU9zxEn9dXux4=;
	b=CK3JGcg8t7PEz7utXVzYcIFcVr0r3i4223Rd76X4KHFb4pvCq42MWURi/WDXKg/jy72W
	 pu6owRZqjIDNE0Oyy8mHk7F3L6lyyCSTGPw3/Eib0wBask95AqOraMxhOIiEKbZvZzQxB
	 hvbZg+cYXOQFczIEc0KJ75Aj69kZvJJnJrGEegqOi0cqzra2EY3o1DmLETTDRyFua0X9r
	 8DzK6baPlI1cSO10hhFwEOCp88dTpECBow9MSHiY5D3Blvmc7GjpUeyMpUYaH1Tae/mN9
	 n8p0YqUzw3ijI30Uurdw45JUNkmmlHBWP0G8i28LAO5vaL5Hdkb1jZ30GtdYCk6FlMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIkPzGVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A44E2606A336;
	Mon, 14 Dec 2026 02:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIkPzGVu
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B7E0B1F0156F;
	Mon, 14 Dec 2026 02:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214612;
	bh=vEBLHSdgnonjTu8TpIyfWXjM9jwQd3YU9zxEn9dXux4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KIkPzGVuE1fhve3vmDBKEqPTHG0pJzyJL2VBcK2yHW0fG/kyEQJwI7toort+MnKad
	 SEFSP7x1p5mZcQgS1Pre+9LZjQISzIow/LHAytHWjnuvPpuqHr2nA7uAavfsN1z/Mt
	 P4PcPKlZSzM54NOdE59UBz1Ct6Ks+JrGdNglFL+O8MoaItf2UtIPiGTl7W//0D5DBG
	 PBJCP0g3oCq5YNsQsUg/z/rB7jYRCDZO9O6+RUwotfgcLZup2OTMwsAlbrr5cB+RyH
	 YU642rJ/WQoKbOFI31WgM7AbjoW5EEJvrKSsIlN9lKZLtHi/PN3d1Vv44AqivhqMBj
	 NzxNA9SQ/cRsQ==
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
	Shuah Khan <skhan@linuxfoundation.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 05/32] KEYS: trusted: Validate public_len before reading key attributes
Date: Mon, 14 Dec 2026 04:13:52 +0200
Message-ID: <20261214021420.1799762-6-jarkko@kernel.org>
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
index 9f32b2302db2..f08f7eac39ab 100644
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


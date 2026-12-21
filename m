Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833703;
	b=AUMUyKpzCG3DZ9wIMZfVoM8bnmdnY0wuiwiy/IswYYO6mJt0XfeEUBM/8WmHL8ILtPc7
	 qB1nsAVJhL6e5ROwssAYJqGtHd04LUWo2BFavFc1OBo6QOeqvU+KzJrULbI6TFrRh0lgT
	 kP5mgmKoaaG95eAsMXJaw9mZuhOD1KgoR9oWGxhJwf4VcY2P1MX0bFvC1+DSDPIXvZIJC
	 ufUldklzyXAtZaEo6UAvoyy6E5bNKlSx2z6y0XdqsCfN2wPVrr+YYZM4VDzZprKRPGSKt
	 HAMH/4DvWlPMLDUpkTfiFMKLHCBJDUEFA7GkCyUWc2k0asLNT0IJK1zBoTHNXSVMBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KJeMCwZLjgGZKeUw3VWwAwISY0J51qhy25Cy2We8qPo=;
	b=aRt++cwpmnC0a6DVlBrUhuaPP/a+ubkWiVlNdIVyrrS/oJJqUqDUyG6ybzaIwkpQqABa
	 cSgUaAxgSTxP4Qqg9rjqGVQPz1WLjxsd3b+i9gfXWwgICewBtS7xUuGtX1FQAA/41Ub5S
	 USd6ov7GSs4/HCIc/6w+ube/p7Hdx9i9HST3hAFT3iDF0msI5UD7RjZlN6Qr5wOZfPoR+
	 4nG67NEzKTRmYux+X0mlhG+vX4YAgFQ5sTWl7ap+AgTc1Se5CtXR4JVJoKZfqxywQIJp4
	 GjbY3IxhM7dBodOKB/T7KKUp6frCiQCIdAXUtDXOlefpgaeRVUjzunNTRyaBuWIhOHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hW6f4KnA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 833C3606A31A;
	Mon, 21 Dec 2026 06:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hW6f4KnA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8ED341F000DE;
	Mon, 21 Dec 2026 06:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833703;
	bh=KJeMCwZLjgGZKeUw3VWwAwISY0J51qhy25Cy2We8qPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hW6f4KnASMIDJQuKKoGCrRCKrRnBNfeLWVoabc9fvL/3twmCsUCbkKbM7dGXRMwIQ
	 pnrD4prqnGLTHwOsSnTLgsmbSNLc4Oc4vmEt+BpkY7Dq0vvdRJrwnhD2SlT8c66Cwq
	 y48rsd05UL2ZtT14XjZIa03J6I3R3uK6yvLmK/xPXASponpWVckZ6k5+3661FcSYio
	 CwjeWmSPaVYRUG2ZXjRbHOENCJE0VEXxVFGlmw9K/Hw4qbubCjQ8BStRCTntmiKlmT
	 qp7eTMrQ6EYC72WmjyAhXXWXFNdnn46SOLhr8bdvXCKkLiVYb9nKpGZ1GxYAEC/1wr
	 pWbJ2SYNRW7ow==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Arun Menon <armenon@redhat.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	stable@vger.kernel.org
Subject: [PATCH 5/7] KEYS: trusted: Validate public_len before reading key attributes
Date: Mon, 21 Dec 2026 08:14:20 +0200
Message-ID: <20261221061422.2218551-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221061422.2218551-1-jarkko@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The objectAttributes field occupies bytes 4 through 7 of TPMT_PUBLIC.
Reject shorter public areas before tpm2_load_cmd() reads the field.

Cc: stable@vger.kernel.org
Fixes: e5fb5d2c5a03 ("security: keys: trusted: Make sealed key properly interoperable")
Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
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


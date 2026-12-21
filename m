Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833685;
	b=nzHaNASaC7qKPcZ0lSoJZzcXG+SYPt1NiYhVBOfjO+3C+20G8tWP7Thf9dZ+/89qVhsg
	 BnN1OtXc7mbTgE00mtTeQgztJb5A8o553Dn0Tj+xtyLHuyIhv0LBBpWlzPfonyIc5Z2Lm
	 /+T5grLrPe32ffwNtejkWiQk2Dtp2ImPuxh3LOYuoF/UGOO2pY2TymXNogiOBbfbN1Evq
	 2TfbdhAOaqU/381KxrtIuN95svRLFZB0CwQn1r3xiZED6vyaz+O6Lp904z9+9mCZ//F2Z
	 GTUYE4/J7fmJLlBopOYVKT0Qq2EBLBsDxUb2/EeBkPDgxfrm0gPLJ77PT+GqJxM2R3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZSGgrDsr0bjJ47lUwWPYUT25/0ShvRKifLq5ehD4sO8=;
	b=GlQHHkc1F4gH+tIvRYjk+p73q4fP8WFm/+7kCfslzKMbR2EdHJYMMDDhtuInm8PY3a3k
	 ZKMZTrzVZGPhSNCAkJw3Z4Op4ojY82Rtmqf2uTwApXP0Suv/NE7rfPxYZHR+YYprDAHVk
	 CzK/UfGZDoHjatAUFohR/LhBsrRbX2F4Pxv0NdyKoBiYCHlOOoQUUa8h5hLZqPHepYvhA
	 ecYFl98qmdxEZ35ODEYD8BRWFJNSL9bOOTlh9uL9e3iVGZ0xqSA6mXIPQiMrvfJT6QQ1z
	 m9m/uHELgR2Zy/PjjzAx71guVyVkOR7JvAK7PSU3C2f5a/fAkryXWB8NpW9lNbYdx0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUOf72dM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 25188606A31A;
	Mon, 21 Dec 2026 06:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUOf72dM
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 621781F000D9;
	Mon, 21 Dec 2026 06:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833685;
	bh=ZSGgrDsr0bjJ47lUwWPYUT25/0ShvRKifLq5ehD4sO8=;
	h=From:To:Cc:Subject:Date;
	b=OUOf72dMq3ylZ6Hb4r2QIgCP+EQYHyE2//ky9sPx80DMcGG+BiQjriR03S2hBwPRs
	 sORx5GNDqLX3a+L1PPUoF58r77ZD0t++IDb26BjxbLR+lLrW5u7zdctO3Qu66H5yxF
	 /KmdpDY1S6bADDAiQ7LyJPx31zuJMyt1NpkbtcGzHBwRhgBGcFtEdyDclE0E3kIiW/
	 jbJUbrzMTVP8GO5H2zVwEhVHE4IO71QaC/tAex84q+tlpsLFCjS83tdPsG8Z9BL7j/
	 udAzkTIzSJUMEa0sZoGaqkyA4EE27OpFbvg8eFQFQRZp6y7s8Se20RLSIu09B0XCrd
	 YUbE3fgmaI8/A==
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
	Stefano Garzarella <sgarzare@redhat.com>
Subject: [PATCH 0/7] tpm: Unsorted collection of bug fixes
Date: Mon, 21 Dec 2026 08:14:15 +0200
Message-ID: <20261221061422.2218551-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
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

OVERVIEW
========

Gathered the patches from [1] and [2], with the excepton of tpm_tis
patches, which are low-hanging fruit perf tweaks. [3] is addressing
tpm_vtpm_proxy issues, including associated bug fixes.

BREAKDOWN
=========

  01-02 Drain callbacks and release resources on probe failure.
  03-04 Validate the NULL primary and the response session attributes.
  05    Check public_len before reading objectAttributes.
  06-07 Avoid redundant TPM_STS reads and defer the settling period
        until the next locality request.

REFERENCES
==========

[1] [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
    https://lore.kernel.org/r/20261220023749.2382873-1-jarkko@kernel.org/
[2] [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
    https://lore.kernel.org/r/20261217235106.2732079-1-jarkko@kernel.org/
[3] [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
    https://lore.kernel.org/linux-integrity/20261220174406.2545901-1-jarkko@kernel.org/

Cc: keyrings@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: linux-security-module@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>
Cc: Arun Menon <armenon@redhat.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Roberto Sassu <roberto.sassu@huawei.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>

Jarkko Sakkinen (7):
  tpm: Drain callbacks when cdev registration fails
  tpm: ibmvtpm: Release resources when probe fails
  tpm: Validate the primary before returning its handle
  tpm2-sessions: Reject mismatched response session attributes
  KEYS: trusted: Validate public_len before reading key attributes
  tpm: tpm_tis: Avoid redundant TPM_STS reads after waiting for VALID
  tpm: tpm_tis: Defer the relinquish settling period

 drivers/char/tpm/tpm-chip.c               |   5 +
 drivers/char/tpm/tpm2-sessions.c          | 115 ++++++++++++----------
 drivers/char/tpm/tpm_ibmvtpm.c            |  51 ++++++----
 drivers/char/tpm/tpm_tis_core.c           |  63 ++++++------
 drivers/char/tpm/tpm_tis_core.h           |   1 +
 security/keys/trusted-keys/trusted_tpm2.c |   3 +
 6 files changed, 132 insertions(+), 106 deletions(-)


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
--
2.47.3


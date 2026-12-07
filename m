Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661371;
	b=DaKzyCAhjP4Dr9yASJ5DlqhB41pC/X01SDvglQWVHyMXG6D9Lo3XimVrO14eduRTrg6E
	 vS7RakIQxJ6D+hMvuA7qhyu93K4A7KG6HDxHsGxju0xs/w3g8Afsza/BsD8X7W4KYww5g
	 ARXDivCn35Kyy5Rge029wu7x1joZNz+DeQv8+0MyG3+oXV5APT/+BXO3kmF3DqmWR8b27
	 HeUHQ/QFDLJgcBzb21T5qBGZjjREEpLUjwEiohAkKMJ4m0FcAy2NHE/GyjdrBYS+5kR33
	 pJ9YHjsoDJH63v8Uob8ecmGqjRxXrTYRH5Ui90976W9W63FbTbhqHD4cvLiAwToshkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Nz+sRYw/k+ZHoqkoL9HNNlfAySjfX7WAFgV3coBogAQ=;
	b=kk6VpbPCMht/K9SvrqE9iCFaoUhLDpHvxt+l9PXol/r5XJUxUObAsEpGkIxJS/1dVqUL
	 cB52QZ9DxhPrc6Vcss/sTUVPpSsPOJaFqvOwgkPqaCswyVxs4ugtFCRJyclnrGESSm9pd
	 ZDQZ3S4t7YKa7X8BYm83a9k6rM9FilbLE0+vVO6tf8RPA7EiGMWJQO42OQNmwNXAFnCjf
	 u4vSmJFhk3rElp698DJJ7fP9vjN+XnwWTnm6WCKHSYr4SPAzX9LiCWzXpE6eupq7qVrD1
	 wvA8V7BpWqiYHZSLYqiniA3v1of3zNADnsBImvWp37FeeXhoaMeUrjgjybRIN2T5Prw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7tuXI0z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BBF92606A321;
	Mon,  7 Dec 2026 16:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7tuXI0z
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E687B1F0093B;
	Mon,  7 Dec 2026 16:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661371;
	bh=Nz+sRYw/k+ZHoqkoL9HNNlfAySjfX7WAFgV3coBogAQ=;
	h=From:To:Cc:Subject:Date;
	b=S7tuXI0zaCyoZNmxcB2tyi2jlii3YhPVwXwSzaPYTgyNeRYAYH2Yt25YC2ehlc6Us
	 Jc3Tr5CGEtJHf9KtfK72L6wlHgZbQHm4Bfm2Df+n28IodptG43LU4BZkcmbMK41hK/
	 ansIDYNinPavV4x2wbb+Vp1sxLSq22nGrCn2uGj9tyXgoND07m5cX5DqViNoIQ/Jpp
	 CA4Ngat+sB9p8qxs/4ZKMSLuDcBeT4wki4ZWOn5mH680r8Em5WAhVsXNE1Q//Nq48R
	 7xRroTkv1N11rkjuVnX4qIAK/SQ4c1ZouLDyaTnJLJyjeS2CVDHQ2dQQABVZb6mUjf
	 ZbcLp2xdK5U4w==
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
Subject: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
Date: Mon,  7 Dec 2026 18:35:40 +0200
Message-ID: <20261207163555.1045690-1-jarkko@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OVERVIEW
========

Seal data in userspace and load it into the kernel as a trusted key. The
TPMKey blob carries the policy alongside the sealed object [1]. This lets
the kernel open its own TPM session and unseal the data when the policy
is satisfied. The plaintext stays in the trusted key.

By large all the implementation is derived using [2] as the reference
implementation, and cross-checking with [1] in order make sure that
all match.

This not an RFC patch set because it completes an incomplete feature
i.e., there is no existential question on merging it.

EXAMPLE
=======

Use a disposable TPM with an empty-auth storage parent at 0x81000042:

    data=000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f

Load a sealed object without a policy:

    tpm2sh seal 81000042 sha256 --data "$data" -O plain.pem
    tpm2sh load --kernel plain-key -I plain.pem 81000042

Bind a sealed object to PCR 7 using a policy expression:

    tpm2sh seal 81000042 sha256 --data "$data" --policy 'pcr(sha256:7)' \
           -O pcr.pem

With embedded-policy support in tpm2sh load --kernel, the load would
read the policy directly from pcr.pem:

    serial=$(tpm2sh load --kernel pcr-key -I pcr.pem 81000042)

Change PCR 7 and try loading the same blob again:

    keyctl unlink "$serial" @u
    printf 'change PCR 7 in this VM\n' > event
    tpm2sh pcr-event 7 -I event
    tpm2sh load --kernel pcr-key -I pcr.pem 81000042

The first load would return a trusted-key serial. The second would fail
because the current SHA-256 PCR 7 value no longer matches the policy.

tpm2sh load is yet to be updated to support trusted keys with policies
but this how that would look like:

     data=000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f
     tpm2sh seal 81000042 sha256 --data "$data" --policy 'pcr(sha256:7)' \
            -O pcr.pem
     tpm2sh load --kernel pcr-key -I pcr.pem 81000042

BREAKDOWN
=========

1. Patches 01-06: Clean up the TPM command paths and make TPM buffer
   reads fallible.
2. Patch 07: Accept 1-128 bytes of unsealed TPMKey plaintext. The old
   32-byte minimum still applies to generated keys and legacy blobs.
3. Patches 08-10: Resolve owner, endorsement, and platform hierarchy
   parents by recreating the storage primary from the TCG H-2 ECC template.
4. Patches 11-13: Validate the embedded commands and compare their
   SHA-256 policy digest with the sealed object's public area. Replay
   the sequence in a kernel-owned TPM session to authorize unseal.
5. Patch 14: Document the TPMKey format and supported policy commands.

VERIFICATION
============

- x86-64 builds passed with CONFIG_TCG_TPM2_HMAC enabled and disabled.
- QEMU with swtpm and HMAC enabled: tpm2sh 1.2.6 loaded the policy-free
  blob with load --kernel. The PCR-bound blob was loaded with keyctl add
  trusted: it loaded before extending PCR 7 and failed after.
- Owner and endorsement hierarchy seal/load round trips passed. The
  platform hierarchy attempt returned TPM_RC_BAD_AUTH.

RESOURCES
=========

[1] TPMKey format draft, section 3.1.8 (Embedded Policy):
    https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-3.1.8
[2] tpm2-library Rust crates:
    https://github.com/jarkkojs/tpm2-library

Cc: keyrings@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-security-module@vger.kernel.org
Cc: rust-for-linux@vger.kernel.org
Cc: Alec Brown <alec.r.brown@oracle.com>
Cc: Alexandre Courbot <acourbot@nvidia.com>
Cc: Alice Ryhl <aliceryhl@google.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Benno Lossin <lossin@kernel.org>
Cc: "Björn Roy Baron" <bjorn3_gh@protonmail.com>
Cc: Boqun Feng <boqun@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>
Cc: "Daniel P. Smith" <dpsmith@apertussolutions.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Gary Guo <gary@garyguo.net>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Miguel Ojeda <ojeda@kernel.org>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: "Onur Özkan" <work@onurozkan.dev>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Peter Huewe <peterhuewe@gmx.de>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Ross Philipson <ross.philipson@gmail.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Tamir Duberstein <tamird@kernel.org>
Cc: Trevor Gross <tmgross@umich.edu>

Jarkko Sakkinen (14):
  KEYS: trusted: Validate public_len before reading key attributes
  tpm2-sessions: Drop TPM2_NAME_SIZE
  KEYS: trusted: Open code tpm2_buf_append_auth()
  KEYS: trusted: Remove dead branch from tpm2_unseal_cmd
  tpm2-sessions: Re-orchestrate tpm2_read_public() use
  tpm-buf: Make tpm_buf_read*() fallible
  KEYS: trusted: Accept short TPMKey unseal payloads
  tpm: Export tpm2_create_primary()
  tpm: Add persistent hierarchies to tpm2_create_primary()
  KEYS: trusted: Resolve TPMKey hierarchy parents
  tpm2-sessions: Add SHA-256 policy sessions
  KEYS: trusted: Verify embedded TPMKey policies
  KEYS: trusted: Replay embedded TPMKey policies on unseal
  docs: trusted-encrypted: Describe TPMKey policies

 .../security/keys/trusted-encrypted.rst       |  74 +-
 drivers/char/tpm/Kconfig                      |   4 +-
 drivers/char/tpm/tpm-buf.c                    |  56 +-
 drivers/char/tpm/tpm-chip.c                   |   2 -
 drivers/char/tpm/tpm-sysfs.c                  |   2 +-
 drivers/char/tpm/tpm2-cmd.c                   |   9 +-
 drivers/char/tpm/tpm2-sessions.c              | 735 ++++++++++--------
 include/keys/trusted-type.h                   |   1 +
 include/linux/tpm.h                           |  47 +-
 include/linux/tpm_buf.h                       |   6 +-
 include/linux/tpm_command.h                   |   9 +
 security/keys/trusted-keys/tpm2key.asn1       |  19 +
 security/keys/trusted-keys/trusted_core.c     |   2 +
 security/keys/trusted-keys/trusted_tpm2.c     | 559 ++++++++++---
 14 files changed, 981 insertions(+), 544 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
--
2.47.3


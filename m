Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873956;
	b=T4CeoSH7x8kiZbswxnQHireyXHaUOyDftUp1DyE005Z0zrs+CESXAxNufkgDOd+S3nI+
	 jv2+KNvAazZWfQvqstJw69kwAOy0Ik2qBdhFvC2G+Jxkn+Df2J4RYCovxcU0bx0FrZl/K
	 8xDdY5aM8N6il/fX0jFcAHScEDklLhGcQ0KcnxFst47eQzChrnznC9rky/ZKYhdZHx9IL
	 /nI124DsYN9Obp9Gz4ePpv/a+aTlA9N9tlfG2ZcOT4FScLwRHrtBh+lvUozlF56Grnt90
	 6rb24ALOp3hGs+3+pq1LJxLNW1lCcR8XpOczS5kQLnP9sz1gfnhjUsQopUvXZ1eDcpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873956;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=crxnM/lPFUf7zIABNe/t6ILdKnbbEDq0VGknzECLjvE=;
	b=H+siAa+Yq65376vxGl5YR4cCHpJxHSutsE7hedj3bH9ECBHlV7csPdbLaM97BzJjtQPs
	 sBWZHitSUt23YtyIBPg/F5wotDdP6GtL3s798uL8mNVx4ki0k9OKzeEID0qs47SplMJKq
	 OcmBf3Ni5wVM3hXvOgwp1/bvn+IPGe1nlPLO8fKY1FX28zIjYjyciqdTLAvmoYyUHIV2K
	 V6kUFIpHucPWxZjeXjpKqqLjwFoiAKcSCFKWLzpsrhJqiyDnPMZ9TB4WlWGxKgd7jfixp
	 1VpPB/LLBLUhqI79tq9TiKJmbxbJP3F3mNwatBl+Gz/bMhnmvKUi7X75YJ2e/FXhH0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3mQ0jyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9A2DA606A31D;
	Thu, 10 Dec 2026 03:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3mQ0jyh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E71EB1F00936;
	Thu, 10 Dec 2026 03:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873956;
	bh=crxnM/lPFUf7zIABNe/t6ILdKnbbEDq0VGknzECLjvE=;
	h=Date:From:To:Cc:Subject;
	b=A3mQ0jyhyZdouueylwDKkShYVEZfCVHkwAeBJNLt2q6GaoM5VvGM57cgixTQs8zX9
	 jsJ5NRFLy7rHuJXSab+t88imSyBIGxpcDQwmiT9c4o2grIlIxGdGOzo/GJJYpHu12e
	 xkW1Tt8KLIMXoEgdapxqY2UWqbJBsOo3o8+wfrGoKxTo1L6v1vHDqj+6A46CrFQ4Td
	 WqCQZiHo6ERrTyaCShfmh9DQuduJdwwMUhIIGx8Aj2+UfN8tX1lv4h+3PCoQ2t21jl
	 1hftVL2L7Ekb0JbZr2OGjgmDXwgUH36jz9TwFNcnEyK0lUdUPzZ5riVxIeZFRk3/mn
	 HHk87fPr2D8cg==
Date: Thu, 10 Dec 2026 05:39:12 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>,
	David Howells <dhowells@redhat.com>, keyrings@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] TPM DEVICE DRIVER changes for v7.5
Message-ID: <axoe4HwRKtPink-1@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git tags/tpm-v7.5

for you to fetch changes up to 774f159e4cf14d775041371130d87c08c6fcbb5e:

  tpm: infineon: validate the received packet length (2026-12-07 19:12:56 +0200)

----------------------------------------------------------------
[GIT PULL] TPM DEVICE DRIVER changes for v7.5

I'll just go through the main parts in their own sections, given the
variety and leave out arbitrary fixes.

tpm_crb: PQC
============

tpm_crb is now supposedly PQC compliant as the new TCG feature allowing to
send 8 KiB commands was added, which is a space requirement for ML-DSA
signing. The feature allows to slice large commands into chunks that fit
into 4 KiB command buffer of an fTPM.

OP-TEE: dTPM driver
===================

OP-TEE gained tpm_optee_dtpm and tpm_optee, which provides shared transport
for tpm_optee_dtpm and tpm_ftpm_tee:

	tpm_optee.ko
	├── tpm_ftpm_tee.ko
	└── tpm_optee_dtpm.ko

tpm_crb_ffa: Avoid boot hang
============================

ACPI TPM2 start method is now cached and FF-A driver only probed  when
ACPI advertises it. This avoids a boot hang on platforms that expose a
firmware-only FF-A TPM service.

/dev/tpm*
=========

The character devices now track their own response read position and reject
io_uring and AIO requests. There is a selftest for the io_uring case.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

----------------------------------------------------------------
Alban Munari (1):
      tpm: Remove enum tpm2_session_types

Arun Menon (7):
      tpm_crb: Add register definitions of TPM CRB chunking fields
      tpm_crb: Split start method into a separate header
      tpm_crb: Add start_cmd parameter to tpm_crb_start wrapper
      tpm: tis_i2c: Use local 4KB buffer to limit memory usage
      tpm: Increase TPM_BUFSIZE to 8KB for chunking support
      tpm_crb: Factor crb_send()/crb_recv() bodies into helpers
      tpm_crb: Implement command and response chunking logic

Breno Leitao (1):
      tpm: Disable a TPM that stops responding

Fang Xieyan (1):
      tpm: infineon: validate the received packet length

Guo Zihao (3):
      tpm: sessions: bound the primary public area by the response size
      tpm: sessions: bound the parameter decryption by the response size
      tpm: ibmvtpm: check the response size against the buffer size

Henri Roosen (1):
      tpm_tis_spi: add reset handling for SLM/SLB9670

Jarkko Sakkinen (2):
      tpm: Cache TPM2 start method
      tpm: Disable TPM on TPM_RC_INITIALIZE

Jorge Ramirez-Ortiz (2):
      tpm: add OP-TEE transport core and a discrete TPM driver
      tpm_ftpm_tee: use the tpm_optee transport core

Rustam Mustafin (3):
      tpm: Track the response read position internally
      tpm: Do not allow io_uring for /dev/tpm0 and /dev/tpmrm0
      selftests: tpm2: test that io_uring reads are rejected

Siddharth Chintamaneni (3):
      tpm: tpm_crb_ffa: Only probe when ACPI TPM2 uses FF-A
      tpm: tpm_tis: Use cached tpm2_acpi_start_method
      tpm: tpm_crb: Use cached tpm2_acpi_start_method

Stefano Radaelli (1):
      tpm: tis_i2c: Add reset delays for ST33KTPM2XI2C

Surendran Kanagaraj (1):
      tpm: Raise the TPM2_SelfTest duration to 4000 ms

Zhouyi Zhou (1):
      tpm: ibmvtpm: Fix unused suspend callback with CONFIG_PM_SLEEP=n

 MAINTAINERS                                |   8 +
 drivers/char/tpm/Kconfig                   |  28 +++
 drivers/char/tpm/Makefile                  |   2 +
 drivers/char/tpm/tpm-dev-common.c          |  81 +++++++-
 drivers/char/tpm/tpm-dev.c                 |   2 +
 drivers/char/tpm/tpm-dev.h                 |   3 +
 drivers/char/tpm/tpm-interface.c           |  41 ++++
 drivers/char/tpm/tpm.h                     |   1 +
 drivers/char/tpm/tpm1-cmd.c                |   1 +
 drivers/char/tpm/tpm2-cmd.c                |   4 +-
 drivers/char/tpm/tpm2-sessions.c           |   8 +-
 drivers/char/tpm/tpm_crb.c                 | 304 +++++++++++++++++++++--------
 drivers/char/tpm/tpm_crb_ffa.c             |   5 +
 drivers/char/tpm/tpm_ftpm_tee.c            | 294 ++--------------------------
 drivers/char/tpm/tpm_ftpm_tee.h            |  35 ----
 drivers/char/tpm/tpm_ibmvtpm.c             |  11 +-
 drivers/char/tpm/tpm_infineon.c            |   5 +-
 drivers/char/tpm/tpm_optee.c               | 253 ++++++++++++++++++++++++
 drivers/char/tpm/tpm_optee.h               |  32 +++
 drivers/char/tpm/tpm_optee_dtpm.c          |  73 +++++++
 drivers/char/tpm/tpm_tis.c                 |  45 +----
 drivers/char/tpm/tpm_tis_i2c.c             |  32 ++-
 drivers/char/tpm/tpm_tis_spi_main.c        |  28 ++-
 drivers/char/tpm/tpmrm-dev.c               |   2 +
 include/linux/tpm.h                        |   1 +
 include/linux/tpm_command.h                |   8 +-
 tools/testing/selftests/tpm2/Makefile      |   2 +-
 tools/testing/selftests/tpm2/test_uring.sh |  15 ++
 tools/testing/selftests/tpm2/tpm2_tests.py |  72 +++++++
 29 files changed, 941 insertions(+), 455 deletions(-)
 delete mode 100644 drivers/char/tpm/tpm_ftpm_tee.h
 create mode 100644 drivers/char/tpm/tpm_optee.c
 create mode 100644 drivers/char/tpm/tpm_optee.h
 create mode 100644 drivers/char/tpm/tpm_optee_dtpm.c
 create mode 100755 tools/testing/selftests/tpm2/test_uring.sh

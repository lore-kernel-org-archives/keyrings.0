Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121970;
	b=d/nYcn6hq3Gv9ycj/3adAc/Ok/XBi/KvmS2I4knbf6vVt+QajreYtAjsebJwfEqIgdGS
	 a/RMJmyAFTiMVSa0TqGuVODFV5RzqqrTugNL9emnwwqOAxSrCGvz0WSGF+hyUL/p1t2qW
	 2znvoFv7XAk9dcVuDwumUSMuFku9NHoYgZ26CfntYNQDG+RMwPEyfQ/w8IUNxUloTcZHy
	 /tMmW0GH7HKKPV+9N8V00QOqtW0hXb8w+Vs7rGhdQnPmq+uGfie8NW6ta6bUOlR43i8Ge
	 50SB1PS2jr/dpDOnMeUKcQALeIOgYPuKTnRv3Q4p5Zj1IjzIMcvzemSxeue8D6rbTJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ibf1htgxJmPuywNPq+FZyivAHxm6vFywSIwNWGm6P1Q=;
	b=TJbX5xL8h2YzeTj8icEE9bYPaUe2RxE9z9mENFgs7ByFvQXSATmFGtIkUgcPydqOJDxv
	 Ay9yRnMIBePFnfsM43w71hd3agfJkQ93/VkyN46BbU9Ium11lK2CfGFvOVOpyfDPkyAn1
	 QVRcgxpDn2f6hf5aHjZmuiDtFz0pWl+2FpZYHw7LP9CAy5VZB1caY3s8ivmjcreSEgoPj
	 Vwhol/no5J9rEFUIW0zsU4/6MRfsO618IvnfmZzWOaXyB8e4y+rQDKXY+w9ulH9GInDnl
	 co7tmneli1p7wEahYokkGmbpsvRIupENgDPwryB8PSRBaWZcu29ycr6hQDwhMoBWvtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbq4SaCD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A784D606A31A;
	Sun, 13 Dec 2026 00:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbq4SaCD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C393C1F00936;
	Sun, 13 Dec 2026 00:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121970;
	bh=ibf1htgxJmPuywNPq+FZyivAHxm6vFywSIwNWGm6P1Q=;
	h=From:To:Cc:Subject:Date;
	b=kbq4SaCDjxl5eidZs0LcQ64qWS+4uwhvrt8qzfw4uH5uDcv70QYIcbz+zJUOFBG2z
	 YlvrexT3I+Tmiq66T/EozStOxqzmgofLOEJ8H/lKGWfjqFtFWwh4rPBJ+cxQiWu5l0
	 hnh2K1g9v6VX7nhilfJSq3Ho5z3q+nuRwEcK+n/7W5XuAmllly0gF/dNRDipE2uFIu
	 cIQge9BAFj7EbDAteUUgc58b4bIuyEO0BMP/kfx4OPoQDEda0cCjvpkQJocKldZaqS
	 qFNPKNxOMuTv3+RcOQ4sCozPyjz36LVyE5j63xVRAXEIc7WY+Qsud51BA63N0HnMsw
	 ZXezqoJVxUtvg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH 0/2] tpm: Opt-in HMAC sessions with tpm.integrity
Date: Sun, 13 Dec 2026 02:29:49 +0200
Message-ID: <20261213002951.116290-1-jarkko@kernel.org>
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

With CONFIG_TCG_TPM2_HMAC, distributions have to decide at build time
whether to use HMAC sessions on every system running the same kernel.
This series moves that choice to the kernel command line.

HMAC sessions and parameter encryption remain disabled by default.
Systems that currently use CONFIG_TCG_TPM2_HMAC=y need to boot with
tpm.integrity=1 to retain that protection. The existing option
tpm.disable_pcr_integrity=1 still excludes only TPM2_PCR_Extend.

The first patch removes an unreachable branch in tpm2_unseal_cmd()
before the second patch replaces the Kconfig option.

Cc: keyrings@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-security-module@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Peter Huewe <peterhuewe@gmx.de>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>

Jarkko Sakkinen (2):
  KEYS: trusted: Remove dead branch from tpm2_unseal_cmd
  tpm: Replace CONFIG_TCG_TPM2_HMAC with tpm.integrity

 .../admin-guide/kernel-parameters.txt         | 20 ++++++----
 Documentation/security/tpm/tpm-security.rst   | 12 ++++--
 drivers/char/tpm/Kconfig                      | 19 ++--------
 drivers/char/tpm/tpm-chip.c                   |  9 +----
 drivers/char/tpm/tpm-sysfs.c                  | 14 +++++--
 drivers/char/tpm/tpm.h                        |  8 +---
 drivers/char/tpm/tpm2-cmd.c                   | 20 ++++++----
 drivers/char/tpm/tpm2-sessions.c              | 31 +++++-----------
 include/linux/tpm.h                           | 37 -------------------
 security/keys/trusted-keys/trusted_tpm2.c     | 10 +----
 10 files changed, 61 insertions(+), 119 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
--
2.47.3


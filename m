Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598723;
	b=c/V8Wl8NnkFzCWNHjLZIgtQ3Md69FJ0hnSNBgWWEIcGXV4G7Dihy29jE/w1qdxy1PZUT
	 qPEjDXba9VhPxW7QvkZAJbV5lshGsoyNiYgg95GLfHGWmWWYZbCRPCVIid8Ayrv1itbYb
	 KywzO8UKA6mwXugQy+SccDKHDAMjgdVn4u/+q+1VV+bLj26GruRu9HrNKik54QhXUiUvK
	 emEXuSGLHpoDshLGBeDFspTvJ9xshwlTqN1m3/XtIolnaYYYrGUUKLLYtj6eK4b91l33a
	 LqUcVvQfcdrLPNx6Hl97m1+PYOHfZnzF2R/5DV8rcjFUzhUtg0QLBpvo+to3otpZouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598723;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=M8hYB7ejRRT1d03yva/QK2uDQD5rVSrSA5/JOsGTNfU=;
	b=qVH+rjPA8YoNHGrIdpR1PZa+QVFVD2cLfR9qiGyTPZwwzYHuS6sko0Byir8I9/pxXc3X
	 A3s/x6yGcEm4xrgHsthnpitZm3yoRPvkdK5dlsKsixQbEDlAfQR2xYtinzOCrbpW9h6Pi
	 c1SIcUe8xebrHtA/7FVgcJCHJ0RqXo9DG4t9ec18sg9nR/RkGTPWV0Dx9aXH+uh+awd2v
	 Pb0pC9gHPsD9Zh1Ih0S4OY9Zwze3zaM76gkqIRFT1j5pkQKBaPbRSG7RHf9dnws9ouDjT
	 rfF3jWABln1MJ7QmzhIjOVXUJiJAuk9zMbIbrqD36yS2VH4Ib4Z02000/RFJhtP/rEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4YJlrBE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E41460A6F5A;
	Fri, 18 Dec 2026 12:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4YJlrBE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC921F000E8;
	Fri, 18 Dec 2026 12:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598722;
	bh=M8hYB7ejRRT1d03yva/QK2uDQD5rVSrSA5/JOsGTNfU=;
	h=From:Subject:Date:To:Cc;
	b=W4YJlrBEMRzyb4NhyiYvNMh8gLgHsoA8X/PAjM8trxCo/AcruDBQEO2ds6RhLbL7H
	 uwRsoinI6E4p88c1XDqgyoiMiibJFK44wMS/ywJvIYEYCU3owfz2ueRJuhNxpG0pKe
	 SaCkBINYj+wzYqAzo6Vj2ohKoHqlR+uXac8ERhNUZR36nvH3eMsVUX2BLt2XIxutO9
	 33g3a8lF40DaEQLismRZ1UwOmCOxRO5jBy8FyEYiyZNSPPEC2gtHSGbj4RN6BL1hfg
	 ZPHjAW+YlhIoZnooICBEMyl4pVUydTTNoshdiDem7SSob5LX7Bu0rOGn94zWb+Jape
	 oWT+/XTc0L4oQ==
From: Hannes Reinecke <hare@kernel.org>
Subject: [PATCH v11 00/11] nvme-auth: switch to use the kernel keyring
Date: Fri, 18 Dec 2026 13:58:29 +0100
Message-Id: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPYtJWsC/4XOy2rDMBAF0F8JWldlRtazq/5H6UKPkSNS7CAX0
 xD875WzqYtNu7wX5sy9s4lqoYm9nO6s0lymMg4tID6dWDz7oSdeUiuYAKERBfB0bv2VX+hWy9D
 zWXJwGYKPmGxUrN1dK+Xy9UDf3ls+l+lzrLfHj1mu7V/aCnKVbTTJOaGJXi9UB/p4HmvPVm5WW
 6I7IlQjLBLlICMYIXeE/pfQ6wqwwktnUPmwI8yW0EeEaQSR7GzO5JUwO8L+EALsEWEbYWxQygk
 wSe4JtyHwcIVrhM5eWqUAO5N2BMLWOJyB0BAUIXTgIETnfyHLsnwD8fn/Y0gCAAA=
X-Change-ID: 20261120-dhchap-keyring-v4-09f0bac1d8c5
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>, 
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>, 
 Martin Belanger <martin.belanger@dell.com>, 
 Ben Boeckel <mathstuf@gmail.com>, 
 Martin Belanger <martin.nvme.dev@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598717; l=5642;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=PocapWJ+Q/oYLA2eJLYmZmfOL6WF/ujnLH9+wm0ucm4=;
 b=c42YSXA2KSeMeHzkVVwDG6pMitAQdmuCyjtIu95xIMpYSm6fPZJQ+IzsPDhtShgqY3p7Xnbda
 hB4uH7by5fkBHNhD8q32wcHmr+7v6MAtGU1uJVzoWVws0es+B7jBLPI
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

Hey all,

the current NVMe authentication code is using a hand-crafted key
structure; idea was to have the initial implementation with a minimal
set of dependencies.
(And me not having a good grasp on how to use the kernel keyring :-)
That had the drawback that keys always had to be specified on the
nvme-cli commandline, so the use of pre-populated keys (eg from an
external key store) is not possible.

So this patchset switches the authentication code over to use
'struct key' to hold DH-HMAC-CHAP secrets. User-facing interfaces
(namely argument to 'nvme connect') remain the same, but the key data
is converted into keys which are stored as a new key type 'dhchap' with
a random UUID as description. These 'generated' keys are ephemeral and
not linked to any keyring to avoid interactions from userspace.
Pre-populated keys on the host side can be specified by using the new
settings 'kxchap_host_key' and 'kxchap_ctrl_key', which accepts a key
serial as argument. The keys have to be reachable from the session
keyring; other keyrings can be linked into that to make them available
for authentication. Once pre-populated keys are used the keys themselves
cannot be exchanged; if a key rotation is requested the keys themselves
need to be updated via 'keyctl update', and the key serial needs to
be written into the 'kxchap_host_key' or 'kxchap_ctrl_key' sysfs attribute
to start re-authentication.
For the target side the configuration interface stays the same, only the
'dhchap_key' and 'dhchap_ctrl_key' configfs attributes now accept a
key serial, too. Once a new key is written into the configfs attribute
the old key gets invalidated so that any currently running authentication
is not interrupted.

The entire patchset can be found at
git://git.kernel.org/pub/scm/linux/kernel/git/hare/nvme.git
branch dhchap-keyring.v11

As usual, comments and reviews are welcome.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
Changes in v11:
- Dropped calls to key_invalidate() for generated keys
- Another round of fixes from sahiko
- Added Reviewed-by tags
- Link to v10: https://lore.kernel.org/r/20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org

Changes in v10:
- Another round of fixes from sashiko
- Switch to ephemeral keys for generated dhchap keys
- Link to v9: https://lore.kernel.org/r/20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org

Changes in v9:
- Rework to drop the key description argument.
- Use 'lookup_user_key' as suggested by Eric Biggers
- Use 'struct key' to pass key references
- Reshuffle patches
- Link to v8: https://lore.kernel.org/r/20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org

Changes in v8:
- Included fixes from sashiko
- Separated out 'psk' and 'dhchap' keytype in separate files
- Link to v7: https://lore.kernel.org/r/20261126-dhchap-keyring-v4-v7-0-ee438ffea527@kernel.org

Changes in v7:
- Fixup next round of issues from sashiko
- Modify to use key_serial_t instead of 'struct key' to pass key references
- Include suggestions from Martin Belanger
- Link to v6: https://lore.kernel.org/r/20261123-dhchap-keyring-v4-v6-0-5082a49715ab@kernel.org

Changes in v6:
- Fixup next round of issues from sashiko
- Fixup kbuild robot issues
- Link to v5: https://lore.kernel.org/r/20261123-dhchap-keyring-v4-v5-0-81eefb4c0724@kernel.org

Changes in v5:
- Fixup issues found by sashiko
- Link to v4: https://lore.kernel.org/r/20261120-dhchap-keyring-v4-v4-0-5f8c7d9926ee@kernel.org

---
Hannes Reinecke (11):
      nvme-auth: modify nvme_auth_transform_key() to return status
      nvme-keyring: use user_describe()
      nvme-keyring: drop nvme_tls_psk_revoked()
      Documentation/security/keys: fixup function name
      nvme-auth: wait for authentication to finish when changing keys
      nvme-common: Separate out keytype 'psk'
      nvme-keyring: add 'dhchap' key type
      nvme-auth: switch to use 'struct key'
      nvme: parse dhchap keys during option parsing
      nvmet-auth: parse dhchap key from configfs attribute
      nvme-auth: distinguish between generated and pre-provisioned keys

 Documentation/ABI/stable/sysfs-nvme  |  33 +++-
 Documentation/security/keys/core.rst |   2 +-
 MAINTAINERS                          |   2 +
 drivers/nvme/common/Kconfig          |  12 ++
 drivers/nvme/common/Makefile         |   4 +
 drivers/nvme/common/auth.c           | 220 +++++++++------------
 drivers/nvme/common/keyring.c        | 155 ++++-----------
 drivers/nvme/common/keytype-dhchap.c | 363 +++++++++++++++++++++++++++++++++++
 drivers/nvme/common/keytype-psk.c    | 126 ++++++++++++
 drivers/nvme/host/Kconfig            |   1 -
 drivers/nvme/host/auth.c             | 153 ++++++++++-----
 drivers/nvme/host/fabrics.c          | 178 ++++++++++++++---
 drivers/nvme/host/fabrics.h          |  14 +-
 drivers/nvme/host/nvme.h             |   6 +-
 drivers/nvme/host/sysfs.c            | 310 ++++++++++++++++++++++++------
 drivers/nvme/host/tcp.c              |  23 ++-
 drivers/nvme/target/Kconfig          |   1 -
 drivers/nvme/target/auth.c           | 196 +++++++++++--------
 drivers/nvme/target/configfs.c       |  62 ++++--
 drivers/nvme/target/nvmet.h          |  15 +-
 drivers/nvme/target/tcp.c            |  13 +-
 include/linux/nvme-auth.h            |  15 +-
 include/linux/nvme-keyring.h         |  48 ++++-
 23 files changed, 1424 insertions(+), 528 deletions(-)
---
base-commit: 68099cf27253a8c89d703a282d3d811446d9453b
change-id: 20261120-dhchap-keyring-v4-09f0bac1d8c5

Best regards,
-- 
Hannes Reinecke <hare@kernel.org>


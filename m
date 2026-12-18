Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586267;
	b=xmUSnfSEFtKcOEVWCSKwx532UB+TpMButsWlIfZUZu/Jwqdk2Xjxr3qtJpRB4pPiN/C8
	 K7PZ67IT7RhjKhRi1aX9SpwCWQ9pE0O9sRoCq1/ekYOSc8tFkiG73fyvZDmWFfEhEi/X6
	 SHcxdO4Ydb3JfttFknthgmmTTFMOC1pvrLZdOwEaxp1sXxSxJAKFzoT1CLw2W7Ztgm9/+
	 whktOaC5Db/cMZEgzA5DwywzZpyopHRPCbmDtCW8PD1xGijqGcu57cr+OTzA2j+9fG4tP
	 TEa3LZIgy5zv+S9jn5pmJCmqEy+L5uOS8Dkb2rpKgp6tg5I6DkxVoid5l8HMExbLGUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586267;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mR/6DFIxhnyR8jjcAzVec0TyeDd2tQ64k2ZgPblDGuY=;
	b=Ms2ldLZw+cOU5xF7sj89S2DXLtac9BW/dflCVGz4W32oixZ25Nq9TwEDDLMTH6bMFAC5
	 rW04kAr358FRD+YwQ6pIarkFGDvq5QrkbfQX+9+M752FjrfKJR1J9syNyNB2fMvvSN4H1
	 gzqibFHzalcLfBxIi7HqPf2KWGn6bZa1ggA0zaJa3QSXDQVX4r5lLDkjUg3tuGYPmMSaK
	 kiVXOhobl6UI3ZWwHydI2ghW+M6ePqE9kjEdJAOPxR/WnOOYudhmF0QpbBUPAnpX9bbgG
	 l6AD6PvHPVmebimvcLVEhnN0Nfu+rEheE+A9hG2eSzm1w9q15QijidRanx9Xbf9rNsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2geqtyv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D4E606A32D;
	Fri, 18 Dec 2026 09:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2geqtyv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72D51F000D9;
	Fri, 18 Dec 2026 09:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586267;
	bh=mR/6DFIxhnyR8jjcAzVec0TyeDd2tQ64k2ZgPblDGuY=;
	h=From:Subject:Date:To:Cc;
	b=O2geqtyv/9li7+nbVICC2Khz2VF3UUiVGlLfeqA6HWmA0lQ0rWCrPM4g2fxNAvtnE
	 6l4TIrWeYnUBRFTK8S4qeqvuSItaataPu1gHupmmEpm/PCYU7pug4rRL9qFWQTNlQj
	 v3KPLmH9dhzwRlkL8dOeDmR/o/ozWTiScyL4bH978kwNfvOK3+Zk5ab07JUxB18BHe
	 ZuiCU6fLlYOzWmRSfpy5eGmGVnxjERZY3Hcf4aIKzNk4I+EzzhSMCasP15xtVZUghX
	 e0UUPW+5ol8NiCelQaB4c4UB+AgQoUSbFmXdXynHKtWgwSMew7fLHkiWYB+LFU+A1X
	 DDemee3OekpNQ==
From: Hannes Reinecke <hare@kernel.org>
Subject: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
Date: Fri, 18 Dec 2026 10:30:35 +0100
Message-Id: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIADz9JGsC/4XOTWrDMBAF4KsErasykjX66ar3KFnI0sgWKXaQi
 0kIvnvlbOpi0y7fg/nmPdhEJdPE3k4PVmjOUx6HGgS8nFjo/dARz7EWTILUQkjgsa/9lV/oXvL
 Q8VlxcAlaH0S0AVm9uxZK+fZEP84193n6Gsv9+WNWa/uXtoIckw0mOic10fuFykCfr2Pp2MrNu
 CWaIwIrYQVRalUAI9WO0P8Sel0BVnrljEDf7gizJfQRYSpBpBqbEnmUZkfYH0KCPSJsJYxtEZ0
 EE9WecBtCHK5wldDJK4sIojHxF7EsyzfRL0jaAwIAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797586261; l=5409;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=DzED+u7SBHpTNOtwV1ptSjKhnKRWnSYHjBofmOxYm8I=;
 b=lnvIMitR7aQzyI3YXb/Je0E3TbwvP5US7lw8GbTHB6oNmbkZ+DsjhNlzt8Cz5J7lABWqiY8H2
 UcCd8EfLlszABZe7g/XRh30v4h/8Kee6MRhlxy9ish2jBPOPflHk5Jr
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
 drivers/nvme/common/keytype-dhchap.c | 365 +++++++++++++++++++++++++++++++++++
 drivers/nvme/common/keytype-psk.c    | 126 ++++++++++++
 drivers/nvme/host/Kconfig            |   1 -
 drivers/nvme/host/auth.c             | 166 +++++++++++-----
 drivers/nvme/host/fabrics.c          | 196 ++++++++++++++++---
 drivers/nvme/host/fabrics.h          |  14 +-
 drivers/nvme/host/nvme.h             |   6 +-
 drivers/nvme/host/sysfs.c            | 332 +++++++++++++++++++++++++------
 drivers/nvme/host/tcp.c              |  23 ++-
 drivers/nvme/target/Kconfig          |   1 -
 drivers/nvme/target/auth.c           | 208 ++++++++++++--------
 drivers/nvme/target/configfs.c       |  62 ++++--
 drivers/nvme/target/nvmet.h          |  15 +-
 drivers/nvme/target/tcp.c            |  13 +-
 include/linux/nvme-auth.h            |  15 +-
 include/linux/nvme-keyring.h         |  48 ++++-
 23 files changed, 1493 insertions(+), 526 deletions(-)
---
base-commit: 68099cf27253a8c89d703a282d3d811446d9453b
change-id: 20261120-dhchap-keyring-v4-09f0bac1d8c5

Best regards,
-- 
Hannes Reinecke <hare@kernel.org>


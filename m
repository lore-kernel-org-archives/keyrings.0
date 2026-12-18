Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609124;
	b=kzjYG5Z7569qZts0C8gyZhaWze+BI39+jczTO165yEaF9PSIw/axIe8aWbbf480s2iHF
	 q4dpRffy2ZXl4ICdXJL4lFh46j8ec3blfx+939l+ep5lYUxTT3QxUHiaWrIFzqJWFQmUT
	 8rboNiq7O/vTIKrn/yhqZJWM5InNcj0D2OrEDWUdAbeG4XCq5Inx1Yqtb05YAjLzL42sD
	 OQrPcU/cyH6GiUNuT13DbzMOiyLg0cLRZ/9eX1GMq5PgHA1su3fwW/LPHrNTUzg0WLz8G
	 L7uar3k/sney1I8BNs+cuXOHeggjfcpdluDGFz7sKmvyT/vifXI83eJQ2tQllnhdRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609124;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0N9DcoHxx4kokssgY9TbbcG1VjSR21jvYUM2ICaYgdo=;
	b=VoG7iA8IjTqGToCuOSLPqhteI5B+Bn+mFGqylccgrrM5WDp+UP0AC+wq0kFrHNCJSrA2
	 fEhQLW0k0Uw3+8NiDQhjYRlZkc3xnXsoSIG5rvrfTFywcmnswLlsGSeOfcxi9vg43FCfS
	 eLYk9rzdbibPxd8GRiboECW1QPwrwr5ihSaJCs/WzRk8ODaeVHoGWQHdcqzpX9Us40wX8
	 ObONA8NiVugy6S5WeQaWdI4VM0Of7SF8T9LzBSMx/clInor6bEdOXZkP+2E4F6QXs6Yq9
	 z7utxc0v+PCqH9Z/GR0GwuyAW9BXSiMx+wFohd2NOleIhlDRwPMYEXXQa0GMbZuH3kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSXmlw5H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB17606A32D;
	Fri, 18 Dec 2026 15:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSXmlw5H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4121B1F000DB;
	Fri, 18 Dec 2026 15:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609123;
	bh=0N9DcoHxx4kokssgY9TbbcG1VjSR21jvYUM2ICaYgdo=;
	h=From:Subject:Date:To:Cc;
	b=mSXmlw5HJO5klk7saaLQYw14LcWcWLkqedux9lEWKGs45reCF7Tc+brf6u/GObXvP
	 4/jbXZJgNnY/iktgHhE1b+0oLAO5rtCeNzENjgx/K6KTP9sKjWPc+Vs8A51h9GZqhg
	 VpxsOX+CDgCEa+nQBZDV2zI2wPJ1a1NOckr3cmwhqccl6sUnS46pZrcfir5EWZHHa9
	 t3+qybn8Gnu0DNFnIUyX7ai791pa8JNDoyny5ZVE4zUmoH2IpLdde+Jmc6eRdK2zKf
	 7ctvkWyleskD20iQAUwR5t6hVsba441ujMB0ijUQANIqHFTY8QkF0KFqk+ZskaA7cw
	 50LkXAgG6rTag==
From: Hannes Reinecke <hare@kernel.org>
Subject: [PATCH v12 00/11] nvme-auth: switch to use the kernel keyring
Date: Fri, 18 Dec 2026 16:51:52 +0100
Message-Id: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAJlWJWsC/4XOTWrDMBAF4KsEresyI2ssKaveo3Shn5EtUpwgF
 9MQcvfK2dTFplm+B/PNu4mJS+ZJHA83UXjOUz6PNaB8OYgwuLHnJsdaCAmyQ5TQxKH2l+bE15L
 HvplVAzaBdwGjCSTq3aVwyt8P9P2j5iFPX+dyffyY1dL+py1gQ8kEHa2VHfPbicvIn6/n0ouFm
 2lNtHsEVcIgc/IqgJZqQ3RPiW5ZAUY6ZTWS8xtCr4luj9CVYFatSYkdSb0hzC8hwewRphLaeCI
 rQUe1JeyKwN0VthJdcsoQAbY6bgiEtbE7A6EiKL1vwYIP1m0RfI5gRVQiCspGbukvcr/ffwBOA
 axMjQIAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609118; l=5866;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=rrPLKkE+GEWoCjpWC2vQpEP0T46v5w0kNTLs9UlDysM=;
 b=l+nq5Nf0MFmNRh5WbbeG2rRk/BYCw3XOl3N2WoXicMwPC0hRY2cxcqEj80NwMOIYluhq4FLVP
 2XEQP3lqM0SCLU10Nf4cuJ62OI+J1OnCH6nf2AArShG7PWgb9V/E3rC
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
branch dhchap-keyring.v12

As usual, comments and reviews are welcome.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
Changes in v12:
- Added a lock to protect key rotation on the target
- More Reviewd-by tags
- More fixes from sashiko
- Link to v11: https://lore.kernel.org/r/20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org

Changes in v11:
- Dropped calls to key_invalidate() for generated keys
- Another round of fixes from sashiko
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


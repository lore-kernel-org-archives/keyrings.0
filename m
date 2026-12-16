Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422678;
	b=TeNJ2hUUrxx1C0vntrZBPzkdufQCnUyFz4M17D/kXetsBPfehFIxwmBLo0rIzAuvBU/o
	 FrdsRJMqFOXPakeIH90pvKonKTULlXvV8lJxVDelkKY3Xdzlk1PO+wH2yZkCMJE3EimUK
	 /VtuF7ewpQJkkM9o31ZMh23xsTLsSV+hZi/N7owtU43WWeXL3ZpQK+HiYtcFwX2TWabsf
	 OK8TN8y5Ze2VFja6YV93JTyogu0pcD9fa6qIJ80VBbprvqehjP0IoKdnilvxlMsVoohKC
	 2qe2arYmUmPn5NtFvKh9NLR3IlHFxUjSFDH+Zy4XGfm0ZvgiKqfkq4W6nhpFu6hr37Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422678;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qz7PidehpR8VC5yo0tHsKqa5tc9Y6TCGsvSEKLXYdTc=;
	b=bmNT/UE1W8CV4fJy4WliUPwRCQ5MuNT4PQ51WA+fbjLew773k3/5Qknq7C43Y6rPzZNo
	 YvzfBSteE9NQyZS09jJzCcsrpoX3DIKAgIkLJjjECKQHYbDm78WssPqlfdCHz3MQaKATK
	 MDXZsLl7WsSifEfFGttX+VxXcS9mwJasMTsrQCiEakGf1qr6FrWbudaz3gc9PA97QHwBx
	 oRJtGULZ6NA/2kP/kh8SYvIVYl9IuoMxv44pVbgdC6E1P/VA1KSA9D6wTRgwDJ3WAZKY4
	 5j7fG+rDvjOHkjFmb8qQ8AgRvp6UUlFXGe+PaJ62eCxFDxQmbYZA359FI8crWfaKOjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SdnTw/eM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15681606A31D;
	Wed, 16 Dec 2026 12:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdnTw/eM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2291A1F01567;
	Wed, 16 Dec 2026 12:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422677;
	bh=qz7PidehpR8VC5yo0tHsKqa5tc9Y6TCGsvSEKLXYdTc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SdnTw/eMd9r5eeIOgdzahpn7XWabghNf91RixLy8VGhuiQV4islKmWL++oEtB/UFj
	 Bzzc1Uq39EGTsmX6AvINy8yQ/HPHc1EF1hTwjUXpUXUinKrbCHILkXE4FZdt4EzoKu
	 17sirm/e69+1ndSOxD0MXHWdZlKDYj7TzvJuzq2j2QztepSjjxd8OErvLJWPVMSmQO
	 Td7T2HCXf9LA8ia570JHwFAJtFupDPZRO1d1NJfp3eSItMpliDlseqbV/v2vgU9oqf
	 drPIGfWM/r6D5DhpLK1qJIjVoA9ZApRyd3fKkMS9rlReknKo9to2+qHCP21JwLT32h
	 SJiUm/Jo6n8ng==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 13:04:05 +0100
Subject: [PATCH v9 05/11] nvme-auth: wait for authentication to finish when
 changing keys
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
Message-Id: <20261216-dhchap-keyring-v4-v9-5-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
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
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422652; l=1975;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=j82uZ6uuMtyCmY9tNF0axd8tpD3xlsyNbXy4LmC5BnE=;
 b=byCSgoW93AZ1uMey258MJapNCl9Hcjr8XsWt61k8Nn7Yag7UCQbtt0BePwpXl7uGFkPv9mfIQ
 p2zn7dcoWrQCzHnL9WO6yN1U12sQHpZts/BShaV2w9Gb8h3Nh1XWfq0
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
to complete on all queues. Otherwise the user might change the keys while
authentication is in progress, causing the authentication to fail and
I/O to be interrupted.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
---
 drivers/nvme/host/sysfs.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 35f871e3e0c0ae49b390f0fb64c538796207a98f..6097a6795bba8babf884f18eecb7e7c4d66d074e 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	if (!dhchap_secret)
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
-	nvme_auth_stop(ctrl);
 	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
 		struct nvme_dhchap_key *key, *host_key;
 		int ret;
@@ -864,7 +863,9 @@ static ssize_t dhchap_secret_store(struct device *dev,
 		kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
+	nvme_auth_stop(ctrl);
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }
@@ -900,7 +901,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	if (!dhchap_secret)
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
-	nvme_auth_stop(ctrl);
 	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
 		struct nvme_dhchap_key *key, *ctrl_key;
 		int ret;
@@ -921,7 +921,9 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 		kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
+	nvme_auth_stop(ctrl);
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }

-- 
2.51.0


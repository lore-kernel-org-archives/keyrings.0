Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609146;
	b=PHP5LsWH+5oHJsZ7C/qCiIQ5DFfT43io7jCTpXE19RgDN8nL+fwyKQHcS9W9dsZq7w8b
	 aeyMcID8ZHaAVU5X0cjvn71pDqiehfj2/Xhv5yRorB8Q5WPbpgZluAj8F4TQieZMKY6L8
	 guqdTEwGkEprZUOuoA4Vip31LQ3Ya4tHxTtqIPnFl73GmJPBQgQvq9gTCzqXyborA0JWW
	 XvwkttG6R0BUjRnjXogUteJf4UQoMez5dp7CXRK+bWY0SYFis85XwmqaVZ7BbXAVJvWVG
	 x8KGZ4ru/xWRyAvNFTWTsdu5TCYP/CEK+cKvVu09wrYdFBiTcym8GdnW9dQ8X5wEIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609146;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yI6dQGQ9KDgwN2p1qquwtQc7hldcfWWPL6+F/pq0/ro=;
	b=qSGfFnIz3J9w4z27LKZW88H8fBkpYUEJa7eewBJad4gsE7z6QM9oAUySD3zR8YdXvGM9
	 /+tnjH1vgMixSvHYMr/tILyj2+sF9s8Ze2lRg+yJm88wCQvcFYZv2bVbUKy4QtL6eEbw4
	 qz18Pfc9YL5GM8tBNkF6tJS98NK2fb3VwRwMbyc18wqrsU3uzevnS1U5SH5nblV93jte5
	 cBok2vciqHO+APxHt1G0T0O1GClKmWK6O7EBgLzxuGFNzCLMmKZVEfLqFpi/0JEp3yc9u
	 48M6vIFfDbwWIJwme2r3bpIc1vwYudz98dXsKWLaIws50OhvnLywOQYQtzAoOjj4FIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmiwmV1A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1EE606A32E;
	Fri, 18 Dec 2026 15:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmiwmV1A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A161F000DB;
	Fri, 18 Dec 2026 15:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609145;
	bh=yI6dQGQ9KDgwN2p1qquwtQc7hldcfWWPL6+F/pq0/ro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EmiwmV1AKlOohyCh9eBICzSbSPnPKWEhR8vpMYNqsxKwf9jbiuvFSk4LDSLvWJjfa
	 WMu38Gc6g+QBmAX7nWytxXDcH/pfcoTXXinXkLrgV1T0QdTfYRWB5i4PVjeBYvn4O8
	 75wFujxWMClNaz8NdX1LXbhVV4L9V9rZMnrpBCxnd2y/HINfu41rQLPMEq6m1fGlku
	 M5sf7g5/vHBDmJvChRt8tugMVwqKrFx/jrNbeWqMWfdUv1eOrZx42zV6QLmXmRZpnz
	 XcohNCGsDnQCad/lF3OAD9zyVEpPPnFj5+w5E+okQQjCbMqUDsPGyNIFKVontVqPYZ
	 Vtpfd9sy5HYNw==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 16:51:57 +0100
Subject: [PATCH v12 05/11] nvme-auth: wait for authentication to finish
 when changing keys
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
Message-Id: <20261218-dhchap-keyring-v4-v12-5-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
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
 Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609118; l=2792;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=xNYk8e6ffau4jMrAS4T++wZFFvHqVVDcUJgQr9vvzto=;
 b=LNCq/0R+4H45SOmqp+IA8z5aJbBmEp7utHMzifrlQN+eY9lzH4KyN9fdcE18aD7YmriCgtOr7
 rw/uN7nKGkLCiBgkR4iwHFdC8+NrJ+odncjH/p+s6XMqVthXuv5Pg44
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
to complete on all queues. Otherwise the user might change the keys while
authentication is in progress, causing the authentication to fail and
I/O to be interrupted.

Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Tested-by: Martin Belanger <martin.belanger@dell.com>
Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/sysfs.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 35f871e3e0c0ae49b390f0fb64c538796207a98f..13f3229b36a5319f5cd66cbe662a3234df06f9a4 100644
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
@@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *dev,
 			return ret;
 		}
 		kfree_sensitive(opts->dhchap_secret);
+		nvme_auth_stop(ctrl);
 		opts->dhchap_secret = dhchap_secret;
 		host_key = ctrl->host_key;
 		mutex_lock(&ctrl->dhchap_auth_mutex);
 		ctrl->host_key = key;
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		nvme_auth_free_key(host_key);
-	} else
+	} else {
 		kfree_sensitive(dhchap_secret);
+		nvme_auth_stop(ctrl);
+	}
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }
@@ -900,7 +903,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	if (!dhchap_secret)
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
-	nvme_auth_stop(ctrl);
 	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
 		struct nvme_dhchap_key *key, *ctrl_key;
 		int ret;
@@ -911,17 +913,21 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 			return ret;
 		}
 		kfree_sensitive(opts->dhchap_ctrl_secret);
+		nvme_auth_stop(ctrl);
 		opts->dhchap_ctrl_secret = dhchap_secret;
 		ctrl_key = ctrl->ctrl_key;
 		mutex_lock(&ctrl->dhchap_auth_mutex);
 		ctrl->ctrl_key = key;
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		nvme_auth_free_key(ctrl_key);
-	} else
+	} else {
 		kfree_sensitive(dhchap_secret);
+		nvme_auth_stop(ctrl);
+	}
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }

-- 
2.51.0


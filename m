Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598745;
	b=DXo63DJDsX1gpVv/gs/Xc3ioDSshwaBhAc+uDB/d4mCk35+Wm1ASTTPgrXFpDcsd0fr/
	 nBIuzDr9pxM9yRITt/oxQBSmmkzypsMQibgiz75YGli5oLkDM8kK7ereFvZy8egS58nVN
	 pernM9DzY8maS8m+Fjj7DybkyjYpJeNm3c1+Y9LmYuzjBQPSdv2LzOxfptxahPihbArrR
	 p0Tj55AIHeHYryWizofuaIBIUOpBlceM2meW+yssZ0lgCJRCbH+Jf4ojqD85VPVteOqrU
	 hOSwCE4W1M+pvOtrGs2BYCPis0xK4ZOwqBiAIA3s3nuY9pQ+c0eVolV/yggXe1lVzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598745;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yI6dQGQ9KDgwN2p1qquwtQc7hldcfWWPL6+F/pq0/ro=;
	b=a3v6mn63lIldwdhQU5638awjhKD6mvE5yKfHPBQsttu4mSmDl9qwmkJ5GgA0eses2e9+
	 U0AN99rQMRa8F6azon8dzXqE6bMGAdj6N79q5s8EIX4BLrZ5kjDVsXE6gqEJgLXbyfDXt
	 6AW/kgjigg7orRW1WIAPm0Hxn9wUJEz6SDMeqHV+WLfr2JB8phyf4LhkhbOW08axiKKyk
	 TH7DHbnWAx0cNjD6phUyG7hqChE02r8W4PTdJre+GVgF8GiaR5pr9fNIBjbdSyxytfMjj
	 Xq5eTA6YoQN6HVc9txaaQoOT1W/Lx7la6coHfC19wpS2YD6wnBqPBUKV1DjWl/QvRRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuA9md09;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26248606A69B;
	Fri, 18 Dec 2026 12:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuA9md09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80551F000DC;
	Fri, 18 Dec 2026 12:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598744;
	bh=yI6dQGQ9KDgwN2p1qquwtQc7hldcfWWPL6+F/pq0/ro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UuA9md09yiW0FPbF7QFdnlTxMFykjfd/ld+PA8ZJXDtiVGeIwLqHiNwLHHTveBLck
	 Trej+731s+VvQqAOfJu6rurC4XZCZ3JoXKomPGX07fgDgktaxFoOVkpk75GpJHSytc
	 9qQof4SlVZ/5pRtsCnqT6p5fmPapsvbbwIPixDir5I2Mvq5p7hDglxblpnbkLgiVnO
	 i3Wc7l9/f8tvNLDx6BfafmAS2KfRw0yhiVNQlVDc17YFg3MvdVze+aXIg1FaqWTapb
	 O31sEGf6riQNBmdm3fPiIOfGItvRQR+whZ6z9JL/pcBgMWMJwk/CTrP4vBgxL3VXNe
	 z/442cb3W/Kqw==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 13:58:34 +0100
Subject: [PATCH v11 05/11] nvme-auth: wait for authentication to finish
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
Message-Id: <20261218-dhchap-keyring-v4-v11-5-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598718; l=2792;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=xNYk8e6ffau4jMrAS4T++wZFFvHqVVDcUJgQr9vvzto=;
 b=t9mgPsMwDwuWgfFj9Awqcwk7Od7jYZspGZPgZVFTYzSVZzdGI/0dsFLwTsnsKf8aifwl2/kut
 zOcY5mHbZMJD6M4W1gTXFIJlThmy2zHzuHt2Ytu+2uGWqg93QGeOp1m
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


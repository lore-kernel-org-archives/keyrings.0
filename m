Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732535;
	b=Ko7bwgTJ5pqwlyvT+rppjZjj1pXfAj8jdJ4RaQIiRaahDs/FXXGzLBPqP7IoUp4N2vmM
	 D4FS3H85U/LZEYsAI3jAyAygZ7JchgxOTO7jaPudKV44QgjQJ7sKgQwujtYhayE/+mjIS
	 7LJnNzyhWTdYPG8YHKdhkOz/roGUJewMQE+ATo+OVJlS6NYIhftBDejo43mIF8M2DyMDU
	 T+eNuaBcYNfnJoyw4t/ho4/hWw+0bIWMlwe7U/SnmiabM7i2UpGCC8gp6SBIxPl02iElr
	 X/FWcOa76ljCq0K2LD1v7bE42CDwWBvVSfa46lsJr+7p5GIPQjaZUx8V9YUd+fEKOTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732535;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5EGgG7iAHRsIkjXClnjf/Z7dYKAiqLutc88QvLWMVQw=;
	b=AM9ymeTEcncwNrq2J3dLS/OCHbfOiNDNOPXvzUmBleSHgJ2JJvnML0HEZG9TQ0kojqqX
	 OwO8QfApP/UwuCp8JK5VxCkvV0i1z1ZD7r5mWFPB0KbcQeJTNTRbj8NWw66+Ay/9Xz9eY
	 ZuM5njhNwiBH0JjwOE1rUWKBEjMtrh6OX4xZQpGB3ZXQPGYEksF/b8eckSv0ty2qd7Qbj
	 3ZAFLxxhUSQC3RunrW3j0qDx52zig/9cvQN3PzqGPbHY2efhIXx+cmIXyiR+pq4E+XZdX
	 wY0KzqIm8wrQ7+0P8fVFN5dsd8+Rl+zgrPF9vNecqCeSNGzrDMyMrkUWnu+abHHspOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqY8ZIgu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17254606A333;
	Tue,  8 Dec 2026 12:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqY8ZIgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8EAD1F00A04;
	Tue,  8 Dec 2026 12:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732534;
	bh=5EGgG7iAHRsIkjXClnjf/Z7dYKAiqLutc88QvLWMVQw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LqY8ZIguA0Hp9cqv2Z9vAxQNvBWYyztKr8ZAR0wtnT4JJLYmgHFvGUfoZumjgNlu0
	 mm0V0PhhJpm/BlZe9PKKpBAx+rrajWCyas13T3OeVCEwS8i5IMIix1Y+Q2xD1qi/TG
	 RfXz2/ebw4eUmtvp33ANlf6GXFe6UXKapMvpLf7fv0aFdXEWolJlCU8zgjabyoccsj
	 AoSaGxeFUgYXR5Pz+EvLAXs7kfaOwJ6yhhxtO6m3/lne7ahX77elobqNxIZpZ/QJBN
	 f1lwrcf91wu5mIgZxEWYI0O0FWDZko3O/V7RX/venFxIn/tiSYO/vafPgTjbaDvUzr
	 xKy7E+OSYYltw==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:14 +0100
Subject: [PATCH v8 12/15] nvme-auth: wait for authentication to finish when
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
Message-Id: <20261208-dhchap-keyring-v4-v8-12-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
In-Reply-To: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=1263;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=c8velmTJMi6sVtZcQdGfUuzVPDE5VCwUYSteY2iq4qY=;
 b=y7DLFAKpMQ2wJkE1PtLBwC1SfsZkjuG0HPGls281pv/+MFVklvyqOFljC/5X7ggxBK5/RL/cH
 S5+WwMsAmpGBZJBLqhZ+oGgViCFSC5fViJWyX7xFJxXqFtP85fPt6+3
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
to complete on all queues. Otherwise the user might change the keys while
authentication is in progress, causing the authentication to fail and
I/O to be interrupted.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
---
 drivers/nvme/host/sysfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 768e167cb283c52e9b5f492c133972ce59edcf48..47e36e1f37c6e4ae9aae84d0b3ba2226ade39bc4 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -892,7 +892,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
-
+	flush_work(&ctrl->dhchap_auth_work);
 	return count;
 }
 
@@ -973,7 +973,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
-
+	flush_work(&ctrl->dhchap_auth_work);
 	return count;
 }
 

-- 
2.51.0


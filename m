Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586290;
	b=SoCFSpAS8CEuhvvQeH5ROmSGNhSaObIUyiLvcw6Gb9IkYpaYJZpEzjL4wuPPQAmykKSx
	 lh/v+fv/ooVgCQ1CEOIE0Z4znoYi4Yuky4uEr882GnqVEA2harMdWFXG8UUOhaRDMzkYh
	 avhx+FT6Q32S1SmSvrp/qjoCma7sfjKwRj+56KWbZzRMUHyZIvXyapWcxKdW8p1Tv38Vr
	 Qs6KEsgqKI8XUJZQk3DpL7vRztwabJMi7W9prkcxsgLKUlCdbNsVoOwqTiFDH6NsiPz0S
	 ZFaVP73EbO5KiGR3Ew640p5vuPcLOHmhBj69y46KFBeYFf8AjFfk8LabkOnLMMn0vsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586290;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Y6nTwwrueZsfvgFVBbM9PxrwvCC9VSHRNmzvp44rMsA=;
	b=dOLTyk8hXXaiNJOeUX8mO61VAL0NvVG1V6xNLLp5eaSAVtIhh1fKGZv+yyz+0VdyReXv
	 eVuSOA/VhQ7vTr06gKGylhO28yxN5u8dhsdeVz3G47WLGh4+gYJonIWxyOxjevDp3Gzep
	 isJtAOnJVAOUfzCls3SkDIDEmRGt/Cjy8Smp2hUIqQBl7/XbWXVox3v/mR5/kMksdEzHw
	 p+ZIEJQ13vpShohW3TXqm144zc0uBGiehErkNrgEp4Tos27qyCWxRdIfyx+glPZ50LxRc
	 rar9Wb1r5eguQ8gS5JXnUujvAL4h31peJnWBf4dnfea+H1wrLfc8k2Y0Xb458xr7neA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THXNFPAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BAE606A331;
	Fri, 18 Dec 2026 09:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THXNFPAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3A61F000DE;
	Fri, 18 Dec 2026 09:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586290;
	bh=Y6nTwwrueZsfvgFVBbM9PxrwvCC9VSHRNmzvp44rMsA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=THXNFPAxjNc2MBKo3S0zYr7HboLB8sxHHJB/YHeqEg9NxTmwblh308NcfBcZ5xQVq
	 chhqKJXnlaxKJKuTmNKNIMjAZoV7ZJxlvvG0oyPciVAIuu/DoIPpfIxErhYXJRKr6U
	 0Cc9Ff2uVVTe8nnPOEa10h/3TPBarP3VVWTMTo215qFOy6AgLE397oDeYHqpa7/nQa
	 lXzd6zJiiGhCmNulCXM66nPUJxNi+EC21QUGPbR9fofa6vSfxiOwlXjfHe3hkENlO8
	 RvwfynTRMWrXPYK+pklsD5Mpd2mBVFF1tSc0PGumyGPjX2fjZYb/hmKMEULV/XAb3X
	 2C6DG/GSsyxow==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 10:30:40 +0100
Subject: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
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
Message-Id: <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797586262; l=2737;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=V35oUnlP9GTF4ZQHXTO4NG2g1kfWE8ulFptZ7r1VkKQ=;
 b=GF26/oAAYPuC6FnFgnxUAt6etZ8mfP9rglj57mu8DzSHIDkV4vS0fJjUznuFcfKectdgUdxZP
 kR5kI7qc6YFBHa2zIpY3ulrd2I2V3cqL/VEvolSEw0KqayxXdMgtMTS
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
to complete on all queues. Otherwise the user might change the keys while
authentication is in progress, causing the authentication to fail and
I/O to be interrupted.

Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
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


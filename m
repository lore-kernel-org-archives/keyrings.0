Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438927;
	b=ane0yGoqgE/fRmQcKtEJ76Brqk/WWg/HfMZ7vKiY11Z5XJAjVFbcEgKKs6tRJTbFRKbJ
	 ik55Ok4kncZz5Qw/y5dYsXVSrmcIScULSF6dTccsBo7irpTIRMP/zyK1J98SbtEH9x7Vu
	 g0gUqze4ZjCHiZFSPoIFf4Ob83Q10xRoPJZUbrICTt7f56TAtt98eeQ6Xzlpn4oqcLQZT
	 RsRHpvYfaYL4adgWdoj6/SJmpKxIGZ1Gbl4edk44CifHACH7l8kzYsVoCpOw1whcK1ZPl
	 qzN2k8ctLqFU1RFp1NzJCccg97Q0HR3lZcNbkzvNfX5XzdnncpKTO0sSBpERYXe71mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438927;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qcg+71zfnkb2++L72HMyUfC/EreuCwwkJVzHpZ441+g=;
	b=qPKhv2kHSI97iKAcJ7gdED+TfB7r4Dx5JaC4TwdVOeRvDwGPnQ+FbpqfPymOYZZxQjbT
	 cgW/jAWhKnoonnWmGTb5nOD8nW8GRtm0RT9anQ81LcP9PSWHIZCB4dSDJjlvaoRPtvKT0
	 CDAxtU/cevZqbqv+1lJ69YC8IA9sdLXTyJAHj4T4ylTUoGYzSzMudtynCQ/O6228EMoV4
	 1l6Kl7S5Qtcvotm1z0VDugb8mmjGqMWJkhhREJqQHWdWP4vpAXsheTJ3KyAl1VhY17Ifv
	 cUAGKCw6Bigijjj3RngaI6vKKQkHkNvWEpNMfhPogFm5frKLuhMEpEFgdt0GOMIwlGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQLOxXy7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EB9606A321;
	Wed, 16 Dec 2026 16:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQLOxXy7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5D081F01562;
	Wed, 16 Dec 2026 16:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438927;
	bh=qcg+71zfnkb2++L72HMyUfC/EreuCwwkJVzHpZ441+g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XQLOxXy7wQPpofjlN8J6ZFZrGfFHBNW72htHJYj25e3oV80dlDyJry6Bf98zf82j8
	 jVsM7el8FB4vQbW5nX69xNB9On9ZVbn15kEaUcvPjn3RCL8THiNr+ffEPRi8O7gynb
	 2clTUOlrE9m8gmk8et3XqNgnllrjXbTHRKagokOMJdHpFU8Tmac1zTzNzQSN+rnZgd
	 iL9h/CLKo4dyzfKER3063eiqRlYrLDHvYghq6ZR5kvi3H11zyiViTbXWcVVftK69Pd
	 5/o7jhrW0T+0/+ofiZYdCrtjhnpFwgiD+os5FRh2m9v4Tv+dy7rJBdwN7aIJkebZrn
	 ZPOiLuIS9Wsjg==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 17:35:00 +0100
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
Message-Id: <20261216-dhchap-keyring-v4-v10-5-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
In-Reply-To: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797438901; l=1303;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=E+43cMAVsgZBl8BwOu5/VXadqDqfp+4+NW8uk0mvpR8=;
 b=zhtfHMosLX1zavNr00jmnWPtcWluRvYtleVjdfPveFrNlKHcnVFTD5efMUN4nElnOvDwMmnJc
 +Fwhdzcobs5ARHXEtSC8BElS2Kh+BkdQGSARGnMuDre7a4MKxIPJeeJ
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
to complete on all queues. Otherwise the user might change the keys while
authentication is in progress, causing the authentication to fail and
I/O to be interrupted.

Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
Signed-off-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
---
 drivers/nvme/host/sysfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 35f871e3e0c0ae49b390f0fb64c538796207a98f..45aeb858bb23af19f12653680d422391eab08a95 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -865,6 +865,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }
@@ -922,6 +923,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }

-- 
2.51.0


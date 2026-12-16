Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439785;
	b=v61TZO6W43LjTz/gvdfWlA0+C1mC/GOgBAxp/SdhWE0Zsxxq3nbcquneNFJLP8T6Pz6y
	 CLkZ4t/8KwvVWPlAwRayZlRb/mABtUs53IxilCIJt1HGlGNZjUEF4X5IqfrjH0+wNxSdR
	 Rsz8NyDydP/k1uOBRtuppUAcj2xEOF3k7KhHnZABDfEQ6TGp9R16tPtyMzyMJenqzJi35
	 7LnNAW3dEhDHSVigVrQGGUcqFxVpuOcDtIWy+82AfqKeUImzRO28a/S8lP7VwXOTNi4Ty
	 cmQBKQnqHEoDLxZM1o126C9QpNbI1ZItg7eHZDOFGpKHgykcK5iQMUpITD7R/rchXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zOQL8huQ8/qZxyBvUEBtBnLGCVTXKtMFYS6uDVrssus=;
	b=WgX/3d7Ft4MhKj2ogH4Os265QcQsO6fDq7jmoq1deQ1IItXO5Nhj4Y2+LM/LDApIsybQ
	 2XeVNmGDAYgJWfc6r6K4rQV8CdLIh862IUEXgM/rqfK0j+7WG1/z+5pncdv1TTssZAMbo
	 Fox0T3LJHK4GoA7oEHU1hntaA2G6809pXxVM05VV0bziGr/DaX2qfMSAjQlHdvcJoidtQ
	 PUAclwl8R+POz0puV5/Z3JSgQnyGabCnm+q6pXsiI1EudWt9gVLD2mg65JYUiEv6JG3dH
	 m032Yl7/Q4hEStKuVE4Iqp0RXtT04xuL8bS8Ch/QhOaQkDQq7dUR6t+5rJa79ABTrDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYOjV56w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AE2606A31D
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 16:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYOjV56w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D16D1F00936;
	Wed, 16 Dec 2026 16:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439784;
	bh=zOQL8huQ8/qZxyBvUEBtBnLGCVTXKtMFYS6uDVrssus=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AYOjV56w+QgVkKWG7xe4HavLUdBt9BdHKmb0x245zhMvn5G/17ryBN+CX2g1c6iod
	 lHD/Fbx9rCWeooBwItdsK3Lj6Amgl6a4UOpg3e6IhcOHgxV01+6J6zrnvQOYDkqbnE
	 4cEy9smD1vv70sF2fIHlUcas7UvJ+RCAbW+vNhz2+xxaG8J4o8sko+f8djA1OmEoc3
	 WbHA15m5Y485JpGLUhJRtoavC5y1aVPChuI8aD1p57mS/FLM/CIqkwAPOALY18fv6W
	 28vmfULG+n18wv3zW1A5Si2bVmGK0Tr5NWjAkFEaywRVL969+r54hBwLItf76zxP2v
	 B/aBs3tTrv3yw==
Message-ID: <sashiko-outbox-273534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
 when changing keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-5-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-5-2aa8028e00fa@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:49:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme-auth: unsynchronized key update and flush_work() in
  sysfs secret stores
--

commit 94a1423f249b596dc83ba53b78d4ac2631b4af67
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: wait for authentication to finish when changing keys

This commit adds flush_work(&ctrl->dhchap_auth_work) to
dhchap_secret_store() and dhchap_ctrl_secret_store() so sysfs key
updates wait for the queued authentication work to finish.

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0a..45aeb858bb23a 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -865,6 +865,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
> =20
>  	return count;
>  }
> @@ -922,6 +923,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device=
 *dev,
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
> =20
>  	return count;
>  }

[Severity: Medium]
Can concurrent writes to dhchap_secret and dhchap_ctrl_secret still
mutate keys mid-authentication or cause flush_work() to return before
authentication runs?

kernfs only serializes writes per open file descriptor, and
ctrl->dhchap_auth_mutex is only held around the key pointer update and
briefly inside nvme_queue_auth_work().  Nothing serializes the full
nvme_auth_stop(), key update, queue_work(), and flush_work() sequence:

CPU0                              CPU1
dhchap_secret_store()
  update ctrl->host_key
  queue_work(..., &ctrl->dhchap_auth_work)
                                  dhchap_ctrl_secret_store()
                                    nvme_auth_stop(ctrl)
                                      cancel_work_sync(...)  <-- cancels
  flush_work(&ctrl->dhchap_auth_work)  <-- returns early

If CPU1 then fails nvme_auth_parse_key(), re-authentication never runs.
Even if both writers pass nvme_auth_stop() (or __nvme_complete_rq()
queues ctrl->dhchap_auth_work on NVME_SC_AUTH_REQUIRED), one store can
swap a key mid-authentication, failing auth and interrupting I/O.

Later commit "nvme: parse dhchap keys during option parsing" drops
nvme_auth_stop() from both handlers, removing the cancellation race, but
still allows concurrent key updates during active authentication.

Serializing key replacement, queue_work(), and flush_work() with a
dedicated mutex (distinct from ctrl->dhchap_auth_mutex to avoid
deadlocking with nvme_queue_auth_work()) would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D5

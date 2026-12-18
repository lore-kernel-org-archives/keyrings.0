Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587059;
	b=PofGZoRZ9/ZA0A/uA1s60K5caTq4nv3GVLaegyXxdsI/2Oj7x7R2mJIyEgz+rQhdrr5i
	 zAPT6gTOfhi/KaMpbm8ObBJGqtedSKS7qKn20TV/r3ZcAHActCyYAZbKk0Qthb6zAJXBu
	 K/h9ph6kwH+UD/6D+U5geup45Mz8ULqPA/9Nsbh5D2SyOeqJUn33b1kR923EFjDwbel+1
	 3FtlhY+OnD59LAJ9bW7TXcKvrZb2waT26Ir2kCSQHjWRS2LkGt9CWeYmXeH5BhoXGrW70
	 Vs6mcopQ0f01KIBldf/EK/RPH6bTKXLP0P6uuiTWRP8QiItpok8Ot6XHnKZsjNXliAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tukw2uBMDErh/8DwIJmqdykBzVWEhAhkWF8j71QuzYc=;
	b=exbKueggaNLO6pEnbfifM1vHzZTjxcR89qqt0nO20aK6NAVvDF6J2+X6mbowmw5B+V99
	 UdmZxXGv0m0XCyX40f8IqVWDFAmEcVN2cNFbz2aA9QKUTM7d5oVIJYUMzA1Iyvnkfonah
	 wimNr39kYTjPKviIKXxHmVDILKQdzDkPibRyTADQahUF5Nsm+egO3+Uxz2s9HVW8xAQrN
	 15LNVDvHqawLGRmQntk7WZSXzHSS02DYrehbbmeEhB/18egh4Ez/BzlW1O/9pNgyk6peH
	 fyIWX4Dw14qDzXRoSjzqObuDRTw+RzOA2m+KJgeGW215pnvGbTCKLdGgmyPouQMs2+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O574kKNA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB87606A32D
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 09:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O574kKNA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84F201F000D9;
	Fri, 18 Dec 2026 09:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587059;
	bh=Tukw2uBMDErh/8DwIJmqdykBzVWEhAhkWF8j71QuzYc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O574kKNAC97eUsQkDiPUocCoAoNftLBz6Vt8qx8isyiHJBIps71VRbx/43HVfXvCT
	 8I4bFztFmEbECP6RMUvYvNrJG8cGrrEFbqNYFphn9XQwaRCtaRX2zRC47zOSksyvaf
	 wlNYem46HEpdTyw8LfeO1YoReD5R2I72L/YfhQIBbnLej2FR2sNe/dH832XqgRqWOJ
	 g5gSoZmWCvfvXftH6mEjpPYbrkQ7nLrPZ/7VrcVPtGTIkhd2vc/feA51yV13dbCGGb
	 SpN4+/YZuYCmi8lr9BRf3mlEY3oNgTc8yzUxbBoQlDLBTZU/X5xe7Cnr/v7AC6bRm7
	 BYTfDWTq1MiEg==
Message-ID: <sashiko-outbox-277223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 08/11] nvme-auth: switch to use 'struct key'
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-dhchap-keyring-v4-v10-8-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-8-12bb3090bc9a@kernel.org>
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
Date: Fri, 18 Dec 2026 09:44:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme-keyring: uninitialized keyref used in
  nvme_dhchap_psk_create()
- [Medium] nvme-auth: key_invalidate() on unlinked dhchap keys triggers
  global keyring GC
--

commit 87c0fca8ea1805b06a05b052738205eee1dfa812
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: switch to use 'struct key'

This commit replaces the internal struct nvme_dhchap_key representation with
kernel struct key objects of the 'dhchap' key type across the common, host,
and target NVMe authentication paths.

> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/k=
eytype-dhchap.c
> index d282d327091a9..04162c913d341 100644
> --- a/drivers/nvme/common/keytype-dhchap.c
> +++ b/drivers/nvme/common/keytype-dhchap.c

[ ... ]

> +struct key *nvme_dhchap_psk_create(const char *data, size_t data_len)
> +{
> +	struct key *key =3D ERR_PTR(-ENOKEY);
> +	const struct cred *cred =3D current_cred();
> +	char *description;
> +	key_ref_t keyref;
> +	uuid_t key_uuid;
> +	int ret;
> +
> +	if (data =3D=3D NULL || !data_len)
> +		return ERR_PTR(-EINVAL);
> +
> +	generate_random_uuid(key_uuid.b);
> +	description =3D kasprintf(GFP_KERNEL, "%pU", &key_uuid);
> +	if (!description)
> +		return ERR_PTR(-ENOMEM);
> +
> +	key =3D key_alloc(&nvme_dhchap_psk_key_type, description,
> +			GLOBAL_ROOT_UID, GLOBAL_ROOT_GID, cred, 0,
> +			KEY_ALLOC_NOT_IN_QUOTA, NULL);
> +	if (IS_ERR(key)) {
> +		pr_warn("failed to create dhchap psk '%s', error %ld\n",
> +			description, PTR_ERR(keyref));
> +		goto out_free;
> +	}
> +
> +	/* instantiate it and link it into the target keyring */
> +	ret =3D key_instantiate_and_link(key, data, data_len, NULL, NULL);
> +	if (ret < 0) {
> +		pr_warn("instantiate dhchap psk '%s' failed, error %ld\n",
> +			description, PTR_ERR(keyref));
> +		key_put(key);
> +		key =3D ERR_PTR(ret);
> +	} else {
> +		pr_debug("generated dhchap psk %08x\n", key_serial(key));
> +	}

[Severity: Medium]
Does this pass an uninitialized keyref to PTR_ERR() in both error paths?

keyref is never assigned, which breaks CONFIG_WERROR=3Dy builds with
-Wuninitialized and logs uninitialized stack data when key_alloc() or
key_instantiate_and_link() fails (e.g., on a malformed DHHC-1 secret).
Dropping keyref and logging PTR_ERR(key) and ret (with %d) fixes both.

[ ... ]

> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index 295e0a9533c89..bec593cba7cd7 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c

[ ... ]

> @@ -1090,11 +1108,13 @@ void nvme_auth_free(struct nvme_ctrl *ctrl)
>  		kvfree(ctrl->dhchap_ctxs);
>  	}
>  	if (ctrl->host_key) {
> -		nvme_auth_free_key(ctrl->host_key);
> +		key_invalidate(ctrl->host_key);
> +		key_put(ctrl->host_key);
>  		ctrl->host_key =3D NULL;
>  	}
>  	if (ctrl->ctrl_key) {
> -		nvme_auth_free_key(ctrl->ctrl_key);
> +		key_invalidate(ctrl->ctrl_key);
> +		key_put(ctrl->ctrl_key);
>  		ctrl->ctrl_key =3D NULL;
>  	}
>  }

[Severity: Medium]
Is key_invalidate() needed here when keys created by
nvme_dhchap_psk_create() are never linked into a keyring?

nvme_dhchap_psk_create() calls key_instantiate_and_link() with a NULL
keyring, so no keyring holds a link to these keys.  key_invalidate()
still calls key_schedule_gc_links(), forcing key_garbage_collector() to
walk key_serial_tree and run keyring_gc() on every keyring in the kernel.

Using key_put() alone still destroys the unreferenced key on controller
teardown or secret rotation without scanning all keyrings.  The same
pattern also appears in nvme_auth_init_ctrl(), dhchap_secret_store(),
dhchap_ctrl_secret_store(), nvmet_setup_auth(), and nvmet_destroy_auth().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v10-0-12bb3090bc9a@kernel.org?part=3D8

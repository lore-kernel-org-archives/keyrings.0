Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610923;
	b=hALcmQbdKaDg6YDM2DRZqq2cdc3AO5ynZBkXJ6LvO3I2GJM0trYeh8y7S2E1qLXKrl9q
	 TsGHcKmfGgvuK7XU2z58Gqh7fOqCOlBvhoakY0fQNtc7qZpNXnZYYICDwt86HfHfAkR63
	 YmIzL43QbHAOQneCSWIK7EJwAQ/r+EEsnWnnD39m9SIgIIQn3CgQRbx7etrornpaB+pTt
	 xHVOyLYt9PSvTGqKEFSFYqKXwTQ4by+I+J1EpqFzB265pq9bK6C02MfxADVSivh5njUMD
	 yoOyQjTfaaf547sZKexl4VnD5bUwhPzOUiFZXwcCflmfnjEmY4LGydWjvvy8xzMy7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e+8KDKvkVxw6SHn27S9wTvopgfaoUQcP/Ui43nTKnOs=;
	b=QMUSAQ4ByVxzEivT6NPYkdBv00RaWRqBWfijTjo9K1RYPjZYMN+k1ufXoU3+09Q9/cwO
	 odFe5IHxVL0Mtkfz0ylgAHZA9vT4xOv14Ss34k2kyfotwc0Rmvp+A85QrUjtvW9CAyX+W
	 WyN2aFhBx1BbK7P/qIyPjTSvfPv37ja9hurL+zJaIz4HLpkIs/sC/+Kr1jDBKIURx351o
	 FpuJD2aeL6vo7aX/BLlKNxbSz8OQx7/awBff74VkCwKywdaL4WCI1y3HiHy1O9xtfwaJm
	 Gx2b9hBQSGQih+zbJmar5VCAfGHubqiVaBBGa/3BVLon8Z/ijGQ39Zc5en6BdpzH4rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bJ/q3Wbv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462FF606A682
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 16:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJ/q3Wbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164B51F000DD;
	Fri, 18 Dec 2026 16:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610922;
	bh=e+8KDKvkVxw6SHn27S9wTvopgfaoUQcP/Ui43nTKnOs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bJ/q3WbvuEGGf77NzjK9dhf1HjFN41DUQcN7NrSPfGAhEyXciMU/7Ivcai2ARB10c
	 ATLpGds81k/AKHeJ+GMTk2UVzLmcNbXILgH4geRSFKSNPK29+eCq8S/7sQ3uMf/RmD
	 T3jlC5tqMghAwYkijz5YgTbnjvqqdCJih/bWf71mgmyrznjizhg1QUV11IVjp7SI6f
	 txcvLMZuuqi10carLygR69zHNRyO50WJMVEYug7+iEKqrZYqAY5dyhh6RKq7ryY5Ie
	 /W2YDw3nlsL7LTi4GHbjRsloNhHW+wR5R89OYfohPdROoqWG3q4RsJxdVNNk6P7Ck1
	 Y+swgRXS8hBZQ==
Message-ID: <sashiko-outbox-278168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 09/11] nvme: parse dhchap keys during option parsing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-9-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
 <20261218-dhchap-keyring-v4-v12-9-e6c531595986@kernel.org>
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
Date: Fri, 18 Dec 2026 16:22:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme: kxchap sysfs serial format diverges from sibling attrs and
  ABI doc
--

commit b9ed543b131d00f7e505db68a24cd57f711de8d8
Author: Hannes Reinecke <hare@kernel.org>

nvme: parse dhchap keys during option parsing

This commit parses DH-HMAC-CHAP secrets into kernel keys during fabrics
option parsing and stores key references in nvmf_ctrl_options instead of
raw secret strings.  It also adds kxchap_host_key and kxchap_ctrl_key
sysfs attributes to expose the key serials.

> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stab=
le/sysfs-nvme
> index 1826df9161d24..eb1cf2acf72f9 100644
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme

[ ... ]

> @@ -183,6 +184,25 @@ Description:
>  		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>  		for fabrics controllers.
> =20
> +What:		/sys/class/nvme/nvmeX/kxchap_host_key
> +What:		/sys/class/nvme/nvmeX/kxchap_ctrl_key
> +Date:		December 2026
> +KernelVersion:	7.4
> +Contact:	Hannes Reinecke <hare@suse.de>
> +Description:
> +		kxchap_host_key: Shows the key serial (in hexadecimal format)
> +		of the key containing the DH-HMAC-CHAP secret for this controller.
> +		Reading returns an empty string if not set or an error code
> +		if the key is invalid.
> +
> +		kxchap_ctrl_key: Shows the key serial (in hexadecimal format)
> +		of the key containing
> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
> +		Same format as dhchap_key.
> +
> +		Only available when CONFIG_NVME_HOST_AUTH is enabled and
> +		for fabrics controllers.
> +

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 3239d402a443f..313ddce553154 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c

[ ... ]

> +static ssize_t kxchap_host_key_show(struct device *dev,
> +		struct device_attribute *attr, char *buf)
> +{
> +	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	struct key *key;
> +	ssize_t count =3D 0, ret;
> +
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	key =3D ctrl->host_key;
> +	if (!key) {
> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
> +		return 0;
> +	}
> +	down_read(&key->sem);
> +	ret =3D nvme_dhchap_validate_key(key);
> +	if (!ret)
> +		count =3D sysfs_emit(buf, "0x%08x\n",
> +				   key_serial(key));
> +	up_read(&key->sem);
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	return ret < 0 ? ret : count;
> +}
> +static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
> +
> +static ssize_t kxchap_ctrl_key_show(struct device *dev,
> +		struct device_attribute *attr, char *buf)
> +{
> +	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	struct key *key;
> +	ssize_t count =3D 0, ret;
> +
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	key =3D ctrl->ctrl_key;
> +	if (!key) {
> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
> +		return 0;
> +	}
> +	down_read(&key->sem);
> +	ret =3D nvme_dhchap_validate_key(key);
> +	if (!ret)
> +		count =3D sysfs_emit(buf, "0x%08x\n",
> +				   key_serial(key));
> +	up_read(&key->sem);
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	return ret < 0 ? ret : count;
> +}
> +static DEVICE_ATTR_ADMIN_RO(kxchap_ctrl_key);

[Severity: Low]
Should kxchap_host_key_show() and kxchap_ctrl_key_show() emit a leading
0x prefix when sibling key-serial attributes in the same directory do
not?

tls_key_show() and tls_configured_key_show() in drivers/nvme/host/sysfs.c
both emit bare %08x without a 0x prefix, and the new ABI documentation
describes kxchap_host_key and kxchap_ctrl_key only as hexadecimal without
mentioning the 0x prefix.

Userspace parsers expecting the tls_key format will diverge unless the
format is aligned or the 0x prefix is documented.

The kxchap_ctrl_key description also references dhchap_key instead of
kxchap_host_key, though commit "nvme-auth: distinguish between generated
and pre-provisioned keys" later in this series fixes that name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v12-0-e6c531595986@kernel.org?part=3D9

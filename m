Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601007;
	b=sdncjbKiawdR8tk+egpaiToD9O7rhsFYKMYp2PNc8dwNqXRT1XxPpL5xVa+dLJNDG0kb
	 aQccTRoYB5NlT9tDbHgDLzTV6/dA89RyWpZDW5SG2bwtitDJla5Rn2xjvkYxmNHf/JCSW
	 0fXRTwIowS0WYS3BJum83Qvjsqn/ch0rKOte0ubtc4FYnZmwDPJ9Lp44E7knXoombC2uO
	 QWRpMO15lubLLZrTW+YjrX2j1Ws9xmpQBdqVLJhaq5nrwVMHu8+UV85CUbs9plowdC7r5
	 PK7vcuK0fcvRHnY0UG+COtYxLZsF1CpTj6narb3ulCR/qsup33vv3tWnlBgPlTS5PTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601007;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pWZRzWi+7nYkrIHm+bRlOtFVDQZOcw0/V2Wol1ZzTL4=;
	b=427ICVFoqkGJMr4CvJTlsW1XXdt4tjh2rdwlvbSv3iZG3lfadzwp5Rk+xf0T27W7+B/T
	 alwv1ug6l4ahJXiHM7GmJZK3HWBZxkYsiDEbWX9BIKAMKNGGmwoKLA1hnRI+agOTW+oYm
	 fkLINa7mNmhDwRnWuSCdrM18QhIzlgj5yx1g/VyRvDLn+yVe+AOEKEqR/z25s0bzkhVGZ
	 lMl37JmPeHikXxCoYFcRdLOEwVBqz4j4EZ2OxHGHgbIQP4G9Eiw8MFpH0Wcl3XEhC8KpK
	 lo6RxM4Lqt1ZxnlXYpqYYF99jqm4s4/54eNHCVi1eLtrYMzDPi1zOAS8vDz6q8N82Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Obn7esux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7A5606A32D
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 13:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Obn7esux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BAF91F000DB;
	Fri, 18 Dec 2026 13:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601007;
	bh=pWZRzWi+7nYkrIHm+bRlOtFVDQZOcw0/V2Wol1ZzTL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Obn7esuxCcmTumYoFonXIuJBkmETyOkjZ8tSmq+v1ZErr0OvAxeHohn8GC+7jTPij
	 u44wnPFLG4hIwWkUAkicNCxzSikieBeR11dRIsiWeWShooZyw9usdFR7PPm88BsOzj
	 I18XmLreanU4iTv3vSFDdzpV0FxJQrQ6Yl9W6Yxo73+XoPyFMGygQleNs63BVvdiEZ
	 lsKqeDuN7yIb2jWeituhb9pcDiFPFFmaIgkd8kJX/h85kK2eG5oPAZIFbmkwaoJtBT
	 2kAnpLcDizgdeVbG1DhoSMvCNLJItaNRKgdPiJXPK/h0keqUQH3nq4T5000qL/Gt6Q
	 POTBYbnuRVUVA==
Message-ID: <sashiko-outbox-277799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 10/11] nvmet-auth: parse dhchap key from configfs
 attribute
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
In-Reply-To: <20261218-dhchap-keyring-v4-v11-10-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-10-4f55c49de35a@kernel.org>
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
Date: Fri, 18 Dec 2026 13:36:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] nvmet-auth: commit message falsely claims old key is invalidated
  on update
- [Low] nvmet-auth: strcspn() breaks keys without trailing colon and
  trailing space
- [Low] nvmet: duplicated key show logic in nvmet_host_dhchap_key_show()
  and ctrl_key
--

commit 5cc7859bc5e2c4e5783729322c2733656e6eb602
Author: Hannes Reinecke <hare@kernel.org>

nvmet-auth: parse dhchap key from configfs attribute

This commit parses DH-HMAC-CHAP keys into struct key when written via
configfs instead of storing the raw secret strings on nvmet_host, and
drops the now unused nvme_auth_extract_key() helper.

> When a new key is written into the configfs interfaces the old
> key gets invalidated such that it'll be cleared out by garbage collection
> once the last reference is dropped.

[Severity: Low]
Is this description accurate about invalidating the old key?

nvmet_auth_update_key() only drops the host's reference with
key_put(old_key) and does not call key_invalidate().  Invalidating the
key would cause nvme_dhchap_validate_key() to fail for existing
controllers still using it, whereas nvmet_host_dhchap_key_store() keeps
existing authentication valid until the host re-authenticates.

[ ... ]

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 669b2b4588c6b..02467180fabc1 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c
> @@ -19,53 +19,61 @@

[ ... ]

>  int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
>  		       bool set_ctrl)
>  {

[ ... ]

> +	len =3D strcspn(secret, "\n");
> +	key =3D nvme_dhchap_psk_create(secret, len);
> +	if (IS_ERR(key)) {
> +		pr_debug("%s: invalid key specification\n", __func__);
> +		return PTR_ERR(key);
>  	}

[Severity: Low]
Can replacing strim() with strcspn(secret, "\n") cause a regression for
keys that have trailing spaces or CR before the newline?

nvme_dhchap_psk_preparse() treats the trailing ':' delimiter as
optional.  When it is omitted, any trailing whitespace left before '\n'
stays in datalen and causes base64_decode() to fail with -EINVAL,
rejecting inputs that strim() previously accepted.

[ ... ]

> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configf=
s.c
> index ff3a8d74de599..dc99478f8c0d1 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c

[ ... ]

> @@ -2234,15 +2235,28 @@ static struct config_group nvmet_ports_group;
>  static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
>  		char *page)
>  {
> -	char *dhchap_secret;
> +	struct nvmet_host *host =3D to_host(item);
> +	struct key *key;
>  	ssize_t ret;
> =20
>  	down_read(&nvmet_config_sem);
> -	dhchap_secret =3D to_host(item)->dhchap_secret;
> -	if (!dhchap_secret)
> -		ret =3D sprintf(page, "\n");
> -	else
> -		ret =3D sprintf(page, "%s\n", dhchap_secret);
> +	if (!host->dhchap_key) {
> +		ret =3D snprintf(page, PAGE_SIZE, "\n");
> +		goto out;
> +	}
> +	key =3D key_get(host->dhchap_key);
> +	down_read(&key->sem);
> +	ret =3D nvme_dhchap_validate_key(key);
> +	if (!ret) {
> +		ret =3D key->type->read(key, page, PAGE_SIZE);
> +		if (ret > 0) {
> +			page[ret] =3D '\n';
> +			ret++;
> +		}
> +	}
> +	up_read(&key->sem);
> +	key_put(key);
> +out:
>  	up_read(&nvmet_config_sem);
>  	return ret;
>  }
> @@ -2267,15 +2281,28 @@ CONFIGFS_ATTR(nvmet_host_, dhchap_key);
>  static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
>  		char *page)
>  {
> -	char *dhchap_secret =3D to_host(item)->dhchap_ctrl_secret;
> +	struct nvmet_host *host =3D to_host(item);
> +	struct key *key;
>  	ssize_t ret;
> =20
>  	down_read(&nvmet_config_sem);
> -	dhchap_secret =3D to_host(item)->dhchap_ctrl_secret;
> -	if (!dhchap_secret)
> -		ret =3D sprintf(page, "\n");
> -	else
> -		ret =3D sprintf(page, "%s\n", dhchap_secret);
> +	if (!host->dhchap_ctrl_key) {
> +		ret =3D snprintf(page, PAGE_SIZE, "\n");
> +		goto out;
> +	}
> +	key =3D key_get(host->dhchap_ctrl_key);
> +	down_read(&key->sem);
> +	ret =3D nvme_dhchap_validate_key(key);
> +	if (!ret) {
> +		ret =3D key->type->read(key, page, PAGE_SIZE);
> +		if (ret > 0) {
> +			page[ret] =3D '\n';
> +			ret++;
> +		}
> +	}
> +	up_read(&key->sem);
> +	key_put(key);
> +out:
>  	up_read(&nvmet_config_sem);
>  	return ret;
>  }

[Severity: Low]
This isn't a bug, but nvmet_host_dhchap_key_show() and
nvmet_host_dhchap_ctrl_key_show() now duplicate the same locking,
validation, and read logic, differing only in host->dhchap_key versus
host->dhchap_ctrl_key.  Could both callbacks share a helper, similar to
how the store callbacks share nvmet_auth_set_key()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v11-0-4f55c49de35a@kernel.org?part=3D10

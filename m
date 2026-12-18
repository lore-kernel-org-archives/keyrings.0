Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610168;
	b=qJakYQ0WRmXEKdg2eBwZY8o6clrXhhLxl2835RpzOmEFAMTbaw9KqTis5esXNIEZyLFq
	 PW6Z+Y9G+C6k6oleBbnZwFkfVorGwr/9kgkPqMpPyxAjGDt/bYcPKBM3egPg2Z2lGC1xr
	 8A8JJfQfZCQ/rlY58HQxdfnpxr3PLcK3cm8naRNzyc5WjDoxEzCSSI18J82MUznziDX5A
	 myBEvfshSQA0gMauELr3DdxQOc2dqQRXaFMlLdTGbSm4VwgncDVqxjAAfx/1up86xVMkA
	 t/AA9UeW5XOTvPQZMy+/b9DW/48SncojMUfZeYz8LBQeX9kbSSI6ANy5Csrp6Au+6QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HKZm3tjxjtfMNDeq18o3O/eQDiqTtN9UCR+cpIAfvKs=;
	b=4x8R2EZBdK2BhZxPY+4W1SIvB1SwAxH1gbzLf2c+SOaxHGSECpsk4Z1mpFZHnghgkSpk
	 6cgIdK0BcWzQWqxtzvUCtcNNEaOQrgfSTbe7dZkbwyjH6SW/rSVWupeqFW63vrhTralSw
	 VOonUWrYLkiwHTj0zwDDO613cQMFlN05yQsVyUfra450ZsktDvnftKsdYcpH3EHfDkbOv
	 h+ohYLu8Vb4KVtFN4NCjMFs1subB+Xl9r8ExVjQceYZd7n3D66xu8E/BRAzzUIxBxaHfO
	 jivQXkm3iJqPcjy9PhWmFBV0YOS5xiVAPLhsYbFhJaqcySlrCblJ0y5BTktd02PAtnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQFHnbt3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A917606A32D
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 16:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQFHnbt3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DD3D1F000DB;
	Fri, 18 Dec 2026 16:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610168;
	bh=HKZm3tjxjtfMNDeq18o3O/eQDiqTtN9UCR+cpIAfvKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TQFHnbt3gD9lYbjDp9q13gmv4SpvMf5lUoR44KI2RGVal7n4lSFNWIXdXJqRIFPCc
	 ClJa965VWTJWrkeb1oBOC3A5d/167wU2mcCWy5KghzvR0L5Z7Tw1TEepppd4xr5/dA
	 p6Vsgd9gRmTM6qaIiD3bJNKsM9SpapDwrcGrhqAJ/4xfrBu8Jyb3vdKfq0AjYRiMvM
	 BC2s4uydxU3IuifgC6lKq+DThsuX9EL20K6vRphwn6vHum7TTxVrKcdiK/T/MG7fOI
	 ZcaJfx6VsLSaINvKjKCrdZzG9yl9BKjtLNuZ9K0AMmwJA5pGBe8G+V3ys+ukyrKLe9
	 xGNh5u+UUIHrg==
Message-ID: <sashiko-outbox-278144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 05/11] nvme-auth: wait for authentication to finish
 when changing keys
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
In-Reply-To: <20261218-dhchap-keyring-v4-v12-5-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
 <20261218-dhchap-keyring-v4-v12-5-e6c531595986@kernel.org>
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
Date: Fri, 18 Dec 2026 16:09:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] nvme-auth: UAF and double-free of dhchap secret across
  nvme_auth_stop()
--

commit aca69ea9d978674b7e7a26b6818431a1d51217e2
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: wait for authentication to finish when changing keys

This commit moves nvme_auth_stop() in dhchap_secret_store() and
dhchap_ctrl_secret_store() after parsing the new key, and adds flush_work()
to wait for re-authentication to complete.

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0a..13f3229b36a53 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>  		struct nvme_dhchap_key *key, *host_key;
>  		int ret;
> @@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *d=
ev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_secret =3D dhchap_secret;

[Severity: High]
Can calling nvme_auth_stop() between kfree_sensitive(opts->dhchap_secret)
and reassigning opts->dhchap_secret cause a use-after-free or double free?

CPU0                              CPU1
dhchap_secret_store()
  kfree_sensitive(opts->dhchap_secret)
  nvme_auth_stop(ctrl)
    cancel_work_sync(...)
    [sleeps on active auth]
                                  dhchap_secret_show()
                                    sysfs_emit(..., opts->dhchap_secret)
                                      <-- use-after-free
  opts->dhchap_secret =3D dhchap_secret

nvme_auth_stop() sleeps in cancel_work_sync() while authentication finishes,
leaving opts->dhchap_secret pointing to freed memory with no lock protecting
sysfs readers or writers.  A concurrent dhchap_secret_store() also reads the
freed pointer in strcmp() and frees it again, causing a double free.

dhchap_ctrl_secret_store() has the same regression for
opts->dhchap_ctrl_secret.  Calling nvme_auth_stop(ctrl) before
kfree_sensitive() and synchronizing updates to the secret pointer avoids
exposing the freed buffer across cancel_work_sync().

Later commits "nvme-auth: switch to use 'struct key'" and "nvme: parse
dhchap keys during option parsing" remove these string fields, but this
regression still affects bisection and standalone stable backports via the
Fixes tag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v12-0-e6c531595986@kernel.org?part=3D5

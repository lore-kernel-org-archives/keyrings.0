Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601614;
	b=Wr1lWiJuGbY/b7WdMJdkPqeOx5V58Hfr2GNg6bv9PbQIB+yfSbu1OtSbfB0FsHQQSMrc
	 ucjknaV+84G+r116waefGZAy4ndXrlYTxNSnoophSATZQISTBqt3TlIiuVdj6zHwnhzbf
	 UotA8mDSygiAo5IfPwsyeAnC3qg+yWFsEa5QkQhdnkDFPzKujciG2HIO+RYs33GOSK+hH
	 rFZFltBQHEb1l+x2A6PyXyQwhtN2B9jiTVp0QKcehZTEXZCq3NI8CVTGx3LIPy1FX1Pzx
	 uIAt1hQsFywT7CpK2+Yb21W6AXcRz5iBvUHcTa+0+K/AEXhw7avynaKlqYq5oUERpEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B/HwkIoURx85V7AyiuCVZMEXClocf9WZZDfS8XhUD48=;
	b=oJT96CmGvmMExt3NH0s5Q60dBAYMKW1z82AcBcqEvzS3cFWn4kKTX0AxttfypIRhj3wW
	 qrV7G117uFvqQurHjbEOSRzDz2/FaqyW359WbZI5awztnErz6orMhHXt9r5N0lLsm8z2L
	 WqVrM44JZOnBGg18R3BcV69kUPEMDNE4XuXJd78ATWWW83R7DBj362W8eEFJQuEaOo6AR
	 4GqcQSvUaTFKcfM/c48a+oQY5mzmf9If/Bu3vOMIwYuYWSPqBc9sz1LdoZKme9lDYPPe3
	 /DDQcj1YNwcxPOewb3YDC5s290jeF+V378qCgxSxBzRq2WUYSvV/GXFjgbVeHRjNy3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mey6VL/7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1E2606A32D
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 13:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mey6VL/7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3731F000DB;
	Fri, 18 Dec 2026 13:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601613;
	bh=B/HwkIoURx85V7AyiuCVZMEXClocf9WZZDfS8XhUD48=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mey6VL/7gvY+sp1WvDouon1hIYf/PfC/QgKgh880YOjVtsfurLPnuv622e2Sa7Yxb
	 1kHGfhwaTUOOjvTYC1vtSpuBD0Y3FNvrYrK5Rpyh/VvElptuYZXvoZWveUnZHwLYNW
	 8sSxQqWYV8ve/q9zbBpQXCJ5uPZK0AsauEjryXThGhPHbwV2n9gLZjEJwaieuiJHtU
	 cIhSewlhLiqKzDWZn6LukB8IBSsI86t81t40xGp0GCpIPqhv/66LrnAAZqk35Gg3Oz
	 oUi3CckcWBCfZWcKMQD1hSOYBinTRkDOft1N8j7tg6c2Uo+fnbP6NmnauVwbGsaQxM
	 Z5gRPtF7LawMw==
Message-ID: <sashiko-outbox-277814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 11/11] nvme-auth: distinguish between generated and
 pre-provisioned keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.nvme.dev@gmail.com>, "Martin Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v11-11-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-11-4f55c49de35a@kernel.org>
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
Date: Fri, 18 Dec 2026 13:46:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvmet-auth: unsynchronized ctrl key release in
  nvmet_setup_auth() causes UAF
- [Low] nvme-auth: undocumented target configfs key serial ABI and
  format mismatch
- [Low] nvmet-auth: nvmet_setup_auth() returns 0 after clearing keys on
  re-auth
--

commit 64512fa198fc4a6d42a918fa36b05e3d11932b6c
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: distinguish between generated and pre-provisioned keys

This commit tracks whether DH-HMAC-CHAP keys were auto-generated or
pre-provisioned, adds host kxchap_host_key and kxchap_ctrl_key fabrics
connect options and sysfs re-authentication support, and allows target
configfs host attributes to accept pre-provisioned key serials.

[ ... ]

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 02467180fabc1..0b2aad63c8c97 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c

[ ... ]

> @@ -193,6 +205,10 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct =
nvmet_sq *sq, bool reset)
> =20
>  	if (!host->dhchap_key) {
>  		pr_debug("No authentication provided\n");
> +		key_put(ctrl->host_key);
> +		ctrl->host_key =3D NULL;
> +		key_put(ctrl->ctrl_key);
> +		ctrl->ctrl_key =3D NULL;
>  		goto out_unlock;
>  	}
>  	host_key =3D key_get(host->dhchap_key);

[Severity: High]
Can dropping ctrl->host_key and ctrl->ctrl_key here cause a use-after-free
when an I/O queue authenticates concurrently?

nvmet_execute_auth_send() on qid 0 calls nvmet_setup_auth() while holding
only sq0->auth_lock and shared nvmet_config_sem.  An I/O queue (qid >=3D 1)
holds only its own sqN->auth_lock when nvmet_auth_reply() ->
nvmet_auth_host_hash() (or nvmet_auth_success1() -> nvmet_auth_ctrl_hash())
passes ctrl->host_key or ctrl->ctrl_key directly to nvme_auth_transform_key=
()
without taking a key reference.

If the administrator clears or replaces the host key in configfs so that
ctrl holds the last reference, a remote initiator can trigger:

CPU0 (qid 0)                       CPU1 (qid >=3D 1)
nvmet_execute_auth_send()          nvmet_execute_auth_send()
  mutex_lock(&sq0->auth_lock)        mutex_lock(&sqN->auth_lock)
  nvmet_setup_auth(..., true)        nvmet_auth_reply()
    down_read(&nvmet_config_sem)       nvmet_auth_host_hash()
    key_put(ctrl->host_key)              nvme_auth_transform_key(
      /* last ref dropped */                 ctrl->host_key, ...)
    ctrl->host_key =3D NULL                  down_read(&key->sem)
                                             <-- use-after-free

The key replacement path later in nvmet_setup_auth() also calls key_put()
on the old ctrl->host_key and ctrl->ctrl_key without controller-wide
serialization, and nvmet_check_auth_status() reads ctrl->host_key
locklessly.  Pinning the key under a controller-wide lock (or holding
per-SQ key references) before calling nvme_auth_transform_key() would avoid
the race.

[Severity: Low]
Should nvmet_setup_auth() return an error when host->dhchap_key is NULL and
reset is true?

During admin queue re-authentication, nvmet_execute_auth_send() calls
nvmet_setup_auth(ctrl, req->sq, true) and checks dhchap_status to abort
immediately with NVME_AUTH_DHCHAP_MESSAGE_FAILURE1.  Returning 0 after
clearing ctrl->host_key lets the exchange proceed to a challenge only to
fail unconditionally in nvmet_auth_reply() when it sees !ctrl->host_key.
Returning NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE when reset is true would
fail immediately while keeping ret =3D=3D 0 for initial connect.

[ ... ]

> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configf=
s.c
> index dc99478f8c0d1..3137d701420ea 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c
> @@ -2248,11 +2248,15 @@ static ssize_t nvmet_host_dhchap_key_show(struct =
config_item *item,
>  	down_read(&key->sem);
>  	ret =3D nvme_dhchap_validate_key(key);
>  	if (!ret) {
> -		ret =3D key->type->read(key, page, PAGE_SIZE);
> -		if (ret > 0) {
> -			page[ret] =3D '\n';
> -			ret++;
> -		}
> +		if (host->dhchap_key_generated) {
> +			ret =3D key->type->read(key, page, PAGE_SIZE);
> +			if (ret > 0) {
> +				page[ret] =3D '\n';
> +				ret++;
> +			}
> +		} else
> +			ret =3D scnprintf(page, PAGE_SIZE,
> +					"%d\n", key_serial(key));
>  	}
>  	up_read(&key->sem);
>  	key_put(key);

[Severity: Low]
Should target configfs format pre-provisioned key serials consistently with
host sysfs and update Documentation/ABI/stable/configfs-nvmet?

nvmet_host_dhchap_key_show() and nvmet_host_dhchap_ctrl_key_show() emit
decimal ("%d\n"), whereas all four host sysfs attributes (dhchap_secret,
dhchap_ctrl_secret, kxchap_host_key, and kxchap_ctrl_key) emit 0x-prefixed
hexadecimal ("0x%08x\n").

Documentation/ABI/stable/configfs-nvmet was not updated and still states
that dhchap_key and dhchap_ctrl_key only accept "DHHC-1:" strings,
contradicting the numeric key serial input in nvmet_auth_set_key() and the
serial read-back here.  The commit message also omits the new
kxchap_host_key=3D and kxchap_ctrl_key=3D fabrics connect options, the host
dhchap_secret and dhchap_ctrl_secret hex serial read-back change, and the
target configfs key serial input and read-back changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v11-0-4f55c49de35a@kernel.org?part=3D11

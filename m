Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611357;
	b=wUXhCbffW7XmmSSO6w7y0WNhCZ4vHvdCMWwbOM2nDd04Upr7PboLMYf0/BRTWO0Cozxx
	 s0wHLa0I6oApvVMGF0HbKaOUbU6ux7pBmIpueU7dCNl4hB5MXuKZY9ODQl4F5Dzvv7uhP
	 1dxFucqD3j4C3Ko45Q0iqX3MAX3dWHzaH1r2HjZkSEdo/60PZICOMSBF8Xc9AqihUwsyN
	 53Z7I3OMuchPIklj4whLOqOmRQLdWsFJzeS4ON8k0C4lqGRSMFHsCPLDgrgJeTIw8cHRT
	 OQtA767KkkhmQISFg0SBK4TCAD7JPCMt9rhgHzRWb+jNY6PI2c7NB/Jd3qJxMt/8uGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/pU1ACRiFx5V4m0iFi9Jyl0OPUyChPesOj2g3aX/1Fk=;
	b=JsoxRxerEDPSsvxS3b3f6ncEf4XAgxlYqU6wtHqDF0V5HfW2LG1oPjEAGn0Df/SU8sSa
	 i/v6k2beg14blfabpGot+iSg3n1IdSaC5MU+aOG1Nb8igBV6ym8ksNTNz6muQy1COfaKa
	 9qRe71SY7WQOiEKUKln8RUVOPzmz3Za5bew55IQvtKoq0fdgX0HzA9UHSxbHk91CZEy4K
	 dxsOc7UlCNF4IgIaHroBJt6mhu1D1s9LElMVzsXb40kmOIkOrtWVs/Qi21vVQSN8z1AEk
	 fhOIgn0wWPQJGPd0z3wSvCGmsRLkBFbk9IRHwuatzLG1yYck7oRFaCqpYjzf49xYnbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViZ31jwJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29E4606A32D
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 16:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViZ31jwJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8549F1F000DB;
	Fri, 18 Dec 2026 16:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611357;
	bh=/pU1ACRiFx5V4m0iFi9Jyl0OPUyChPesOj2g3aX/1Fk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ViZ31jwJOdZ0IXcxj12b/Of3VreKiqTSlg4Z2p+3dmJjd0f/oD9QYNhZJ6RohRKuO
	 OIw31ZoaGE5Eszw7SUmcYJWFk4LPv+tEImkk+QRnWL+cm/0nowpw1mAuit8cAHnRtd
	 ZYB5I6bIOGOz2ZVuq7HUfMay4lORZOE5ThXCdhUpCQvdgkQ9Lp7YZBdHWqJwhftCWN
	 jqrAYAGWFNXshvBhEsOH5rcQGmD5OO6ub6SWDlmY+AHe8GoYyoffyd2H/RTdGwamgh
	 b3mjqoTeLzguPmWYEQslRU92MVPTMDIZ73RziweAZx5A6eVwN5kPisYLaHVsOhOkJ6
	 Bo1EcOpRQ/Y3Q==
Message-ID: <sashiko-outbox-278174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/11] nvme-auth: distinguish between generated and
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
In-Reply-To: <20261218-dhchap-keyring-v4-v12-11-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
 <20261218-dhchap-keyring-v4-v12-11-e6c531595986@kernel.org>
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
Date: Fri, 18 Dec 2026 16:29:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvmet-auth: unsynchronized ctrl key release in
  nvmet_setup_auth() causes UAF
- [Medium] nvme-auth: generated keys never invalidated and host opts
  pins old key
- [Low] nvme-auth: undocumented target configfs key serial ABI and
  format mismatch
- [Low] nvmet-auth: nvmet_setup_auth() returns 0 after clearing keys on
  re-auth
--

commit 843aa95f2a16a831665ad1ebe5842809bb7dec74
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: distinguish between generated and pre-provisioned keys

This commit adds tracking for whether DH-HMAC-CHAP host and controller keys
were auto-generated or pre-provisioned, adds fabrics connect options and
sysfs/configfs support for pre-provisioned key serials, and restricts
re-authentication updates to the corresponding attribute on the host side.

[ ... ]

> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index ba1408d951a13..643fa0a778bad 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c
> @@ -1028,12 +1028,16 @@ static void nvme_auth_clear_key(struct nvme_ctrl =
*ctrl, bool is_ctrl)
>  {
>  	struct key *key;
> =20
> +	if (!ctrl->opts)
> +		return;
>  	if (is_ctrl) {
>  		key =3D ctrl->ctrl_key;
>  		ctrl->ctrl_key =3D NULL;
> +		ctrl->ctrl_key_generated =3D false;
>  	} else {
>  		key =3D ctrl->host_key;
>  		ctrl->host_key =3D NULL;
> +		ctrl->host_key_generated =3D false;
>  	}
>  	if (key) {
>  		dev_dbg(ctrl->device, "%s: drop dhchap%s key %08x\n",

[Severity: Medium]
Should generated keys actually be invalidated when dropped, and should
rotation release the old key from ctrl->opts?

The commit message says the generated flag marks keys to be invalidated
after use and when replaced on the target, but key_invalidate() is never
called in drivers/nvme/.  nvme_auth_clear_key() and
nvmet_auth_update_key() only drop old keys with key_put().

On the host side, dhchap_secret_store() and dhchap_ctrl_secret_store()
replace ctrl->host_key or ctrl->ctrl_key without updating
ctrl->opts->dhchap_key or ctrl->opts->dhchap_ctrl_key, so the superseded
initial generated key stays pinned in memory until nvmf_free_options().

Note that on the target side, calling key_invalidate() directly in
nvmet_auth_update_key() would make nvme_dhchap_validate_key() fail for any
in-flight authentication using old_key, contrary to the commit message.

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

[Severity: High]
Can dropping ctrl->host_key and ctrl->ctrl_key here cause a use-after-free
on a concurrent I/O queue authentication?

On qid 0, nvmet_execute_auth_send() holds only sq0->auth_lock and
nvmet_setup_auth() takes only shared nvmet_config_sem.  An I/O queue in
nvmet_auth_reply() or nvmet_auth_success1() holds only its own
sqN->auth_lock and passes ctrl->host_key without a key_get() pin:

CPU0 (qid 0)                        CPU1 (qid >=3D 1)
nvmet_execute_auth_send()           nvmet_execute_auth_send()
  mutex_lock(&sq0->auth_lock)         mutex_lock(&sqN->auth_lock)
  nvmet_setup_auth(ctrl, sq0, true)   nvmet_auth_reply()
    down_read(&nvmet_config_sem)        if (!ctrl->host_key) ...
    key_put(ctrl->host_key)             nvmet_auth_host_hash()
      /* last ref dropped */              nvme_auth_transform_key(
    ctrl->host_key =3D NULL                   ctrl->host_key, ...)
                                            down_read(&key->sem)
                                              <-- use-after-free

Once an admin clears or replaces a generated key in configfs,
ctrl->host_key holds the final reference, so key_put() on qid 0 frees it
while CPU1 locks key->sem in nvme_auth_transform_key().  The key
replacement path later in nvmet_setup_auth() has the same race.

Serializing updates and reads of ctrl->host_key and ctrl->ctrl_key with a
controller-wide lock, pinning with key_get() around
nvme_auth_transform_key(), and updating the pointer before key_put()
would close this race.

[Severity: Low]
When reset is true, should this !host->dhchap_key branch return a non-zero
failure status instead of 0?

During qid 0 re-authentication, nvmet_execute_auth_send() expects a
non-zero return to abort with NVME_AUTH_DHCHAP_MESSAGE_FAILURE1.
Returning 0 after clearing ctrl->host_key sends a challenge before failing
in nvmet_auth_reply(), and makes nvmet_check_auth_status() return true for
qid 0.

Returning a failure status such as NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE
when reset is true would abort immediately at negotiate.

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
Should nvmet_host_dhchap_key_show() and nvmet_host_dhchap_ctrl_key_show()
format key serials as 0x%08x to match the host sysfs attributes, and
should Documentation/ABI/stable/configfs-nvmet be updated?

All four host sysfs attributes (dhchap_secret, dhchap_ctrl_secret,
kxchap_host_key, kxchap_ctrl_key) emit 0x%08x, whereas target configfs
emits decimal %d.

Documentation/ABI/stable/configfs-nvmet still states that dhchap_key and
dhchap_ctrl_key accept only "DHHC-1:" strings, without documenting the
numeric key serial input in nvmet_auth_set_key() or serial read-back.

The commit message also omits these target configfs ABI changes, the new
kxchap_host_key=3D and kxchap_ctrl_key=3D fabrics connect options, and the =
hex
serial read-back on host dhchap_secret and dhchap_ctrl_secret.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v12-0-e6c531595986@kernel.org?part=3D11

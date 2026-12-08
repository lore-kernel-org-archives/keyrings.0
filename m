Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733759;
	b=kOevGjl9KbPwJbjMZOgPNNy026Ji/4+/KWiPiVpWuEIeEbneq2J7XKIKxd8Y3i4NlCqh
	 YB12yjGLcbMEKW/wU4BdQyw4VpR2JmxZU3KxDHvjsKpgqera78bIaeV39OIabKJV8juQ7
	 w90sHxeZsTi2L3KfCSQQ1tmWuHWkEm260yjbCV1Ts2h1g1/nEr974MKha3P0kVZkMxvFN
	 jWQAAnEws8PaHmH92bhCnMDdp+irWzAZSy9/MYuuPTnXVXpr+sm5ThO3qhGTp9kkIOJZC
	 IZdRBC7sAAbFrbVJcD1TkdOYJ6fCrHdec4n6y9tqqr8W4SJFuyxYvxFqhFvAhX2bODA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8bdV8yFqMnBDqQfWYF462VD+B7ko/H+cA6izUb3nSz8=;
	b=mdZqgcS8f66paaHNDDYzF3y6h4tPEXYtA1ltomnzLRU70ybfpuGlHv+pHQ9DCpG27yMB
	 NFSkVUYnauaHvoZfRWHVJ8hVvWnVMvEOb9BtQ7G5jCBNVJKDv1/EInbuRf9yrWYB7KtEM
	 xO/cS8rRk7CIf7YSXrIq0rLwtv9Ksat0ode5xHwWFu/PBj8cGnuZ9TkxL0o9kZmBTl/6V
	 mcP3GGzuLBPdE7azRP4hMy9wSdjuAv+rujm35I9KVj2QjY+7l1GACYzulADtx89pt3rQc
	 IjTLs+Za1xJOWhVAHELaB8SWtorGlkriXJgqnZIzY+oSwtPWTWnieawe9x7C5xYTzbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lqp8CUhI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD7B606A32F
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lqp8CUhI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D97B31F0092B;
	Tue,  8 Dec 2026 12:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733758;
	bh=8bdV8yFqMnBDqQfWYF462VD+B7ko/H+cA6izUb3nSz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lqp8CUhId80DC2ht/Z4SorAnxf4J/YW6s9KEOzVIbqT6JIL1p6DzZmMpwoay2uVWL
	 FUzd/hAnOOC9kQlcZHqK6Xo6L1LJeVt3M4Kn+Qjlfm3Cr7u+sd/sTfwdd7SaRE2VJD
	 0wDJY2qLQ/AqVOLFAulhC4wcboKkHqXUhxXN+wU9CokS1lKZKa+/5GpHA8EnRQjsGC
	 aeoaRT6rx7QSFTlcxQst31lADZ9v9AV/cuNitGxto+30EFjPKEur08txdu1uJb1xLz
	 rtmv2cBqdCfNgu8lB+jUVRJtb9gywicD4m6r7tzVnK8ajQwWR6fWILdtyOj+3AL7CH
	 MKOiewuV5Bx7w==
Message-ID: <sashiko-outbox-256489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/15] nvmet-auth: parse dhchap key from configfs
 attribute
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-9-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-9-78b559207d47@kernel.org>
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
Date: Tue, 08 Dec 2026 12:42:37 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] nvmet-auth: ERR_PTR dereference in nvmet_auth_update_key()
- [High] nvmet-auth: unbalanced up_read() and unlocked key read in
  configfs show
- [Medium] nvmet-auth: nvmet_auth_update_key() returns error after
  committing key
- [Medium] nvmet-auth: key_revoke() in nvmet_auth_update_key() breaks
  shared ctrl keys
- [Low] nvmet-auth: configfs key show alters unset ABI and hides
  vanished keys
- [Low] nvmet-auth: nvmet_auth_update_key() revokes active key on serial
  match
--

commit cb79dde9c5c8b45139dca31490ca654cf14dc769
Author: Hannes Reinecke <hare@kernel.org>

nvmet-auth: parse dhchap key from configfs attribute

This commit changes struct nvmet_host to store DH-HMAC-CHAP key serial
numbers instead of raw secret strings, looking up the keys via key_lookup()
when setting up controller authentication or reading the configfs attribute=
s.

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index e1c60e5360a0d..bc645cccdd5cd 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c
> @@ -19,54 +19,79 @@
> =20
>  #include "nvmet.h"
> =20
> +static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
> +				 struct key *new_key)
> +{
> +	key_serial_t old_key_id =3D 0, new_key_id =3D key_serial(new_key);
> +	struct key *key =3D NULL;
> +
> +	if (set_ctrl) {
> +		if (host->dhchap_ctrl_key) {
> +			if (host->dhchap_ctrl_key =3D=3D new_key_id) {
> +				if (new_key)
> +					key_revoke(new_key);
> +				return 0;
> +			}
> +			old_key_id =3D host->dhchap_ctrl_key;
> +		}
> +		host->dhchap_ctrl_key =3D new_key_id;
> +	} else {
> +		if (host->dhchap_key) {
> +			if (host->dhchap_key =3D=3D new_key_id) {
> +				if (new_key)
> +					key_revoke(new_key);
> +				return 0;
> +			}
> +			old_key_id =3D host->dhchap_key;
> +		}
> +		host->dhchap_key =3D new_key_id;
> +	}

[Severity: Low]
Should the equality branches skip key_revoke(new_key)?  Because serial
numbers are unique among live keys, revoking new_key invalidates the exact
key that host->dhchap_ctrl_key or host->dhchap_key continues to reference.
If an unlinked old key's serial is later reused for a newly created key,
this revokes the active key while returning 0, causing later authentication
to fail with -EKEYREVOKED.

> +	if (!old_key_id)
> +		return 0;
> +
> +	key =3D key_lookup(old_key_id);
> +	if (IS_ERR(key)) {
> +		pr_warn("%s: failed to lookup old %s key %08x\n", __func__,
> +			set_ctrl ? "ctrl" : "host", key_serial(key));

[Severity: High]
Does key_serial(key) dereference an ERR_PTR here?  key_serial() only checks
for NULL, so passing ERR_PTR(-ENOKEY) dereferences key->serial instead of
printing old_key_id.

Since nvmet_auth_set_key() drops its reference with key_put(key) after
storing the serial, unlinking and garbage-collecting the old key makes
key_lookup(old_key_id) fail, oopsing while nvmet_config_sem is held for
writing.

> +		return PTR_ERR(key);
> +	}

[Severity: Medium]
Should this return 0 instead of PTR_ERR(key) when old_key_id is no longer in
the keyring?  host->dhchap_ctrl_key or host->dhchap_key has already been
updated to new_key_id, so returning -ENOKEY reports a configfs write failure
to userspace even though the new key is already installed and active.

> +	pr_debug("%s: revoke %s key %08x\n", __func__,
> +		 set_ctrl ? "ctrl" : "host", key_serial(key));
> +	key_revoke(key);
> +	key_put(key);
> +	return 0;
> +}

[Severity: Medium]
Can calling key_revoke(key) here break active controllers that still use the
old key?  nvmet_setup_auth() now installs the shared struct key from
key_lookup() directly into ctrl->host_key and ctrl->ctrl_key, and
key_revoke() immediately marks it revoked and clears its payload.

If an administrator rotates a key during an in-flight handshake, or a host
authenticates an I/O queue (where nvmet_execute_auth_send() does not re-run
nvmet_setup_auth()) before qid 0 re-authenticates, nvme_auth_transform_key()
fails key_validate(key) with -EKEYREVOKED and tears down the controller via
nvmet_ctrl_fatal_error().  Unlinking the old key from the keyring or
deferring revocation until controller references drop would preserve the
soft-state behavior documented in nvmet_host_dhchap_key_store().

[ ... ]

> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configf=
s.c
> index ff3a8d74de599..c615c9a14b6c1 100644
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
> +	key =3D key_lookup(host->dhchap_key);
> +	if (IS_ERR(key)) {
> +		page[0] =3D '\0';
> +		ret =3D 0;
> +	} else {

[Severity: Low]
Is this intended to change the output for an unset dhchap_key (and
dhchap_ctrl_key in nvmet_host_dhchap_ctrl_key_show()) from "\n" to 0 bytes?
Checking for !host->dhchap_key before key_lookup() would also avoid looking
up serial 0 and would let vanished configured keys report "<invalid>\n"
rather than looking unset while nvmet_setup_auth() still rejects connection=
s.

> +		if (nvme_dhchap_validate_key(key))
> +			ret =3D sprintf(page, "<invalid>\n");
> +		else {
> +			ret =3D key->type->read(key, page, PAGE_SIZE);
> +			if (ret > 0) {
> +				page[ret] =3D '\n';
> +				ret++;
> +			}
> +		}
> +		up_read(&key->sem);
> +		key_put(key);
> +	}

[Severity: High]
Is this an unbalanced up_read(&key->sem) and an unlocked key->type->read()
call (in both nvmet_host_dhchap_key_show() and
nvmet_host_dhchap_ctrl_key_show())?

Neither key_lookup() nor nvme_dhchap_validate_key() returns with key->sem
held, since nvme_dhchap_validate_key() releases key->sem before returning.
Every read of a configured key attribute therefore underflows key->sem.coun=
t,
causing any later down_write(&key->sem) such as key_revoke() to hang
permanently while holding nvmet_config_sem.

Because key->sem is not held across key->type->read(), nvme_dhchap_psk_read=
()
also calls user_key_payload_locked(key) without the lock and can race with
concurrent revocation:

CPU0                              CPU1
nvmet_host_dhchap_key_show()
  nvme_dhchap_validate_key(key)
    down_read(&key->sem)
    up_read(&key->sem)
                                  key_revoke(key)
                                    down_write(&key->sem)
                                    user_revoke(key)
                                      rcu_assign_keypointer(key, NULL)
                                      call_rcu(..., user_free_payload_rcu)
                                    up_write(&key->sem)
  key->type->read(key, ...)
    upayload =3D user_key_payload_locked(key)
    upayload->datalen             <-- NULL pointer dereference

Holding down_read(&key->sem) across validation and key->type->read() fixes
both the unbalanced unlock and the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D9

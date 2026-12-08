Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734694;
	b=VklICGLWAdnLDTXyBLmzYfcHxHdqYF2T0BDvQEnXLb+hWTRNF0QwJdkIcuiwCe7VrZZI
	 LzqXf505NSl9otNmYx4XlMnmPdnErqpMV2tJ7mvr4pKKfwgmlXHendEc6OBFCDE3ej/MJ
	 reCc9+GYwMCJqXbkrNR3HyMxcG5xLcUH0eCHfyNyBddiPwkyifOCtrTnuGODOz4d6orH0
	 /NlIPPdZ9mqwKZ+JMeq82bwyLh83PznuTY2n4Dhx3ThJljeSdMmy2RRVAgOI1FYcNGgs3
	 P6w47Zxw3XtQ3nsHtdNlTJ3h3jpgjzEbB2UrcpQezHCWDdTozndyCEL+x35unGarFdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xj3cwZcbPW37x6vn8VunUhRhatV2xUh6XLpkii+OfZU=;
	b=5Q83MboF5fwHC6Y1HhGDY1i7f1itl+IzJFL3fOWLQwxsx4chEL2fsy0+Y9oMgvG4lJbE
	 2boJEukIo2hEW0Sx0WRpTSf3H9yPrzh0dTZRFZXRbIAcOxM6QTvgLetrwtNDB4y90RaWL
	 Kc1G5/9vGIa6HdvPpEArNDxHrjhu5EfAuBvpFQCXfb5lD21NLPBvqLB+UF33A7SFSqVKn
	 0/hILTeYWPrQ5vU7jfrUacjpdYmdRHIBxHJL6L9hLnls9mkxokpNf6iWlHntlGp2xNd90
	 9wndoGroVxapl02r0YBBLxFNYmOXvhsDNrEJNTQfoRKqT6lIKb+eg/UMKVJHYoK9YFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfpKm0js;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A60606A31D
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfpKm0js
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED30A1F0092B;
	Tue,  8 Dec 2026 12:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734693;
	bh=Xj3cwZcbPW37x6vn8VunUhRhatV2xUh6XLpkii+OfZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZfpKm0js1ROeI5xR1YFkjnYQ6b8SvW3MTBbn6OHM3YZKOvDa1aoqPD+smYeUBCUL3
	 fSWP4dPownaOxq3Jh1ZfyJ6o31oERaSkSiTs1Zt6IUxWUVzEh+S+U2ViFs2U29bjVk
	 0Rfy678IJyICX9ITanb1FH3A/HILJuReCILc65uZ8rTrG67WOmRK+P0JsqIZfFPJxi
	 Ib+GVpncvGWEIx8Z1LGqAQcPJgvKzEQtQol0OozDu0ZOh4O9FrE5JpzycXazWB+6c5
	 xKVLEj0EWzefuzY6PlH3WYCgPWR2A3aUWSuGze2H3Bq/HKtT+Px+S0/KAO5gCmRUDX
	 yo7aSUt5Oosxw==
Message-ID: <sashiko-outbox-256543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 15/15] nvmet-auth: do not allow to change
 pre-provisioned keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-15-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-15-78b559207d47@kernel.org>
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
Date: Tue, 08 Dec 2026 12:58:12 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] nvmet-auth: unbalanced up_read() and unlocked read in
  dhchap key show
- [High] nvmet-auth: ERR_PTR dereference via key_serial() in
  nvmet_auth_update_key()
- [Medium] nvmet-auth: leak of generated key on -EPERM in
  nvmet_auth_update_key()
- [Medium] nvmet-auth: nvmet_auth_update_key() rejects identical
  pre-provisioned key
- [Medium] nvme-auth: key refcount leak in nvme_auth_extract_key() on
  invalid key
- [Medium] nvmet-auth: nvmet_auth_update_key() blocks replacing dead
  pre-provisioned keys
--

commit a3fd1ec2ca77be695eeb94884122d5543046962d
Author: Hannes Reinecke <hare@kernel.org>

nvmet-auth: do not allow to change pre-provisioned keys

This commit adds a force parameter to nvmet_auth_update_key() so that
replacing or clearing a pre-provisioned DH-HMAC-CHAP key fails with
-EPERM unless forced by nvmet_auth_clear_key().

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 3ee2b887d4dd3..2a8dcb199aca6 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c

[ ... ]

> @@ -28,6 +28,8 @@ static int nvmet_auth_update_key(struct nvmet_host *hos=
t, bool set_ctrl,
> =20
>  	if (set_ctrl) {
>  		if (host->dhchap_ctrl_key) {
> +			if (!host->dhchap_ctrl_key_generated && !force)
> +				return -EPERM;
>  			if (host->dhchap_ctrl_key =3D=3D new_key_id) {
>  				if (new_key && new_generated)
>  					key_revoke(new_key);

[Severity: Medium]
Does this early -EPERM return (and the matching host->dhchap_key check
below) leak new_key when it was newly generated?

When userspace writes a raw DHHC-1 secret over a pre-provisioned key,
nvmet_auth_set_key() calls nvme_auth_extract_key() ->
nvme_dhchap_psk_create() first, which links a new key into nvme_keyring
with KEY_ALLOC_NOT_IN_QUOTA and no expiry.  Returning -EPERM without
calling key_revoke(new_key) leaves that key permanently linked in
nvme_keyring after nvmet_auth_set_key() only calls key_put(key), leaking
kernel memory and keyring entries until module unload.

[Severity: Medium]
Should the host->dhchap_ctrl_key =3D=3D new_key_id check (and the matching
host->dhchap_key =3D=3D new_key_id check below) run before returning -EPERM?

Right now, writing back the same pre-provisioned key description or serial
to configfs fails with -EPERM instead of succeeding as a no-op, breaking
idempotent configfs save/restore and making the identical-key check
unreachable for pre-provisioned keys.  On the host side,
dhchap_secret_store() only returns -EPERM when the serial differs.

[ ... ]

> @@ -73,8 +77,8 @@ static int nvmet_auth_update_key(struct nvmet_host *hos=
t, bool set_ctrl,
> =20
>  void nvmet_auth_clear_key(struct nvmet_host *host)
>  {
> -	nvmet_auth_update_key(host, false, NULL, false);
> -	nvmet_auth_update_key(host, true, NULL, false);
> +	nvmet_auth_update_key(host, false, NULL, false, true);
> +	nvmet_auth_update_key(host, true, NULL, false, true);
>  }

[Severity: High]
Can nvmet_auth_clear_key() trigger an invalid pointer dereference in
nvmet_auth_update_key() when a pre-provisioned key was already removed from
the keyring?

Because struct nvmet_host only stores key_serial_t without pinning the key,
a pre-provisioned key can be unlinked and garbage-collected before
nvmet_host_release() calls nvmet_auth_clear_key().  In
nvmet_auth_update_key() (from commit "nvmet-auth: parse dhchap key from
configfs attribute"), key_lookup(old_key_id) then returns ERR_PTR(-ENOKEY):

drivers/nvme/target/auth.c:nvmet_auth_update_key() {
    ...
	key =3D key_lookup(old_key_id);
	if (IS_ERR(key)) {
		pr_warn("%s: failed to lookup old %s key %08x\n", __func__,
			set_ctrl ? "ctrl" : "host", key_serial(key));
		return PTR_ERR(key);
	}
    ...
}

key_serial(key) only checks for NULL and dereferences key->serial on the
error pointer, causing a kernel oops.  Printing old_key_id instead (or
skipping key_lookup() when generated is false) avoids this.

> @@ -87,7 +91,8 @@ int nvmet_auth_set_key(struct nvmet_host *host, const c=
har *secret,
> =20
>  	if (!secret || !strlen(secret)) {
>  		down_write(&nvmet_config_sem);
> -		ret =3D nvmet_auth_update_key(host, set_ctrl, NULL, false);
> +		ret =3D nvmet_auth_update_key(host, set_ctrl, NULL,
> +					    false, false);
>  		up_write(&nvmet_config_sem);
>  		return ret;
>  	}

[Severity: Medium]
Will passing force =3D false here (and in the replacement path below) leave
an nvmet_host stuck if its pre-provisioned key is revoked, expired, or
unlinked?

Since nvmet_host does not pin struct key, an externally managed key can
expire or be revoked or garbage-collected, after which keyctl update fails
and configfs reports <invalid> or an empty string.  Because
nvmet_auth_update_key() unconditionally returns -EPERM whenever
dhchap_key_generated is false, administrators cannot clear or replace the
dead key via configfs and must unlink the host from all subsystems and
recreate its configfs directory to recover.

> @@ -98,7 +103,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const =
char *secret,
>  		return PTR_ERR(key);
>  	}
>  	down_write(&nvmet_config_sem);
> -	ret =3D nvmet_auth_update_key(host, set_ctrl, key, generated);
> +	ret =3D nvmet_auth_update_key(host, set_ctrl, key, generated, false);
>  	up_write(&nvmet_config_sem);
>  	key_put(key);
>  	return ret;

[Severity: Medium]
Does nvme_auth_extract_key() (called right above this hunk, added in commit
"nvme-auth: allow to specify the key by key serial") leak a struct key
reference when a numeric key serial fails validation?

drivers/nvme/common/auth.c:nvme_auth_extract_key() {
    ...
	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
		key =3D key_lookup(key_serial);
		if (!IS_ERR(key)) {
			if (!nvme_dhchap_validate_key(key)) {
				*generated =3D false;
				return key;
			}
		}
	}
	/* Check if @input is a key description */
	key =3D nvme_dhchap_psk_lookup(input);
    ...
}

When key_lookup() finds a non-dhchap or revoked key,
nvme_dhchap_validate_key() fails and key is overwritten without calling
key_put(key), preventing that key from ever being freed.

[Severity: Critical]
Are nvmet_host_dhchap_key_show() and nvmet_host_dhchap_ctrl_key_show()
(added in commit "nvmet-auth: parse dhchap key from configfs attribute")
missing down_read(&key->sem) before reading the key and calling
up_read(&key->sem)?

drivers/nvme/target/configfs.c:nvmet_host_dhchap_key_show() {
    ...
	if (IS_ERR(key)) {
		page[0] =3D '\0';
		ret =3D 0;
	} else {
		if (nvme_dhchap_validate_key(key))
			ret =3D sprintf(page, "<invalid>\n");
		else if (host->dhchap_key_generated) {
			ret =3D key->type->read(key, page, PAGE_SIZE);
    ...
		up_read(&key->sem);
		key_put(key);
	}
    ...
}

nvme_dhchap_validate_key() acquires and releases key->sem internally, so
both show callbacks run key->type->read() (which expects key->sem held via
user_key_payload_locked()) unlocked and then execute an unbalanced
up_read(&key->sem).  Because both configfs attributes use CONFIGFS_ATTR
(mode 0644), any unprivileged local user can corrupt key->sem (deadlocking
later key revocation or host teardown) or race with key updates to trigger
a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D15

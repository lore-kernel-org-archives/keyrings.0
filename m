Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423859;
	b=CDeEi4FE706C25Ga8TFxtntXOqCai8WS2Fsh7FvlgLP6yFeaKjtIF3Ld1w6aHzlYt6GK
	 GgRUuYdqYKY7YD179vic7ZbtLl1Jz3Akvy29RV7N+VQBaF5lkpeD9MEzjrOumGhxTHJb/
	 QYyiu0T5FeA62OhyCOET0Dpph4AQUi24cNMHNAMcZQ2UhU3sy6Z5HTUUF/sEK6WfacIPH
	 ngxoX5egw5gjhKp6j8yua0SoZX7s+8zRIzNHNSQT72niL3SuwrjEmb0ADT1EX1TyDGTzi
	 VztGymMnzetK0AQ4G66uvle4xQfUVHIIrBG9QFA4Pzkr/88SLXKse+1dhh6To+Et+cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423859;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jyfc4teKI6FUJx0z4WwEzr2kMTgPGDaV/qQ3pwYrYes=;
	b=2599TrA1oQ4BLGUFNix+GuDWNqJYOl89880JOSxp9NwxRqoP2hqSZ/r2oSikeg9nnU9e
	 bd0vaSJ456F/IFEIc4+VFPO75s1t7fvZFUiHkAWBUHdW71taaqXcCQ8uuyaWUl4u5LAW6
	 K5FXWyypzcQfQOiA57wIkLw2I93K3xn/3sbhBA6DKV4q8mBjVh6GkoKGb84e6wSMK5ILP
	 KetcUavlXyRQasqX1rg4DrbcspNCxA2XA4Er8dbuUTOH+iPPOK5hh8ZJkwWbw8JQ4oNzq
	 qoCg0HWZQXZlCC/zmPI5gg1YQlSs4eF+ctpBJuxsnUKHQ2lNK18eG1vyD0ijbY+C2ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlkNuxwm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FF8606A31D;
	Wed, 16 Dec 2026 12:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlkNuxwm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681331F00936;
	Wed, 16 Dec 2026 12:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423859;
	bh=Jyfc4teKI6FUJx0z4WwEzr2kMTgPGDaV/qQ3pwYrYes=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HlkNuxwmEjjxHWA2XAt43ASPfo1n0r0t5/e8uC9e0+kil9LYwHfFED374KqRbe/F6
	 uHxQSG67YNETDYNqk5N0xLnH3sIgft4InDUrDXKaPka1pjoXqqmiB0XxMTtDjd3tfs
	 WQJ2SbqAjtXJBYDyQ3KJsgAq8ycXJ7BsZDLIN7+UOZld0oT2v7bFkEIDZ0CGvCleXa
	 Do72fZSCHkhOGmL+8ToH4Tg1w+GReJjYLCXCpjoZhS0Dl0wQkrKJ1KwQgavtdkjCWi
	 YMHsQhPWtobChqO27v2vHP42YwOGkmu7jBSOzohJw7eK0X8bTylQ3XPR/WlWWcjpce
	 w9RSsYLJAAVTg==
Message-ID: <sashiko-outbox-273010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 9/9] pseries/plpks: expose PKWM wrapping key
 management to userspace via sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srish Srinivasan" <ssrish@linux.ibm.com>, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu, James.Bottomley@HansenPartnership.com, jarkko@kernel.org, zohar@linux.ibm.com, linux-security-module@vger.kernel.org, nayna@linux.ibm.com, rnsastry@linux.ibm.com
In-Reply-To: <20261216105019.981823-10-ssrish@linux.ibm.com>
References: <20261216105019.981823-1-ssrish@linux.ibm.com>
 <20261216105019.981823-10-ssrish@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 12:24:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pseries/plpks: unvalidated label metadata/length in
  wrapkey_populate_keys()
- [Medium] pseries/plpks: missing rollback in create_store() on flush
  timeout
- [Low] pseries/plpks: missing kobject_del() in wrapkey_sysfs_init()
  error path
--

commit b8ca3dd9312ac9a68634314ae163c1710a4daa00
Author: Srish Srinivasan <ssrish@linux.ibm.com>

pseries/plpks: expose PKWM wrapping key management to userspace via sysfs

This commit adds a sysfs interface under /sys/firmware/plpks/wrapkey to
create, list, revoke, unrevoke, and delete user-created PKWM wrapping
keys.

> diff --git a/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c b/arch/=
powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
> new file mode 100644
> index 0000000000000..e838f9896d12d
> --- /dev/null
> +++ b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
> @@ -0,0 +1,389 @@

[ ... ]

> +static int wrapkey_populate_keys(void)
> +{
> +	u8 *obj_labels_buf =3D NULL, *entry;
> +	u64 obj_labels_count =3D 0, i;
> +	u16 obj_label_len, namelen;
> +	const char *label;
> +	int rc;
> +
> +	rc =3D plpks_get_object_labels(&obj_labels_buf, &obj_labels_count,
> +				     PLPKS_WRAPKEY_COMPONENT);
> +	if (rc) {
> +		pr_err("Retrieving object labels failed. rc=3D%d\n", rc);
> +		return rc;
> +	}
> +
> +	entry =3D obj_labels_buf;
> +	for (i =3D 0; i < obj_labels_count; i++) {
> +		obj_label_len =3D get_unaligned_be16(entry);
> +		namelen =3D obj_label_len - PLPKS_MAX_LABEL_ATTR_SIZE;
> +		label =3D (const char *)entry + PLPKS_OBJLABEL_LEN_FIELD_SIZE +
> +			PLPKS_MAX_LABEL_ATTR_SIZE;
> +		entry +=3D PLPKS_OBJLABEL_LEN_FIELD_SIZE + obj_label_len;
> +
> +		if (!namelen)
> +			continue;
> +
> +		if (namelen =3D=3D strlen(PLPKS_DEFAULT_WRAPKEY_LABEL) &&
> +		    !memcmp(label, PLPKS_DEFAULT_WRAPKEY_LABEL, namelen))
> +			continue;
> +
> +		if (!is_wrapkey_label_alnum(label, namelen))
> +			continue;
> +
> +		rc =3D wrapkey_key_add(label, namelen);
> +		if (rc)
> +			pr_err("Failed to add <%.*s>. rc=3D%d\n", namelen, label,
> +			       rc);
> +	}
> +
> +	kfree(obj_labels_buf);
> +	return 0;
> +}

[Severity: Medium]
Should wrapkey_populate_keys() validate the label_attr metadata and check
namelen against PLPKS_MAX_NAME_SIZE before calling wrapkey_key_add()?

plpks_get_object_labels() filters entries only by metadata->prefix, while
state_show(), state_store(), and delete_store() all hardcode
PLPKS_VAR_LINUX and construct_label() assumes PLPKS_LABEL_VERSION and
PLPKS_MAX_LABEL_ATTR_SIZE.  A PLPKSWR-prefixed object with a different
metadata->os (such as PLPKS_VAR_COMMON) or header attributes would still
be exposed under keys/<label>, causing state and delete operations to fail
with -ENOENT or collide with a Linux key, and blocking create_store() with
-EEXIST.

In addition, if an alphanumeric label exceeds PLPKS_MAX_NAME_SIZE, it
creates a keys/<label> directory whose state attribute fails with -EINVAL
in construct_label() and which cannot be removed because
wrapkey_prepare_var() rejects it with -ENAMETOOLONG.

[ ... ]

> +	rc =3D plpks_gen_wrapping_key(&var);
> +	if (rc) {
> +		pr_err("creation of wrapping key <%s> failed. rc =3D %d\n",
> +		       (char *)var.name, rc);
> +		goto out_unlock;
> +	}
> +
> +	rc =3D wrapkey_key_add((char *)var.name, var.namelen);
> +	if (rc) {
> +		pr_err("adding sysfs entry for wrapping key <%s> failed. rc =3D %d\n",
> +		       (char *)var.name, rc);
> +
> +		/* Do not leave a key that cannot be managed behind. */
> +		if (plpks_revoke_wrapping_key(&var) ||
> +		    plpks_del_wrapping_key(&var))
> +			pr_err("rollback of wrapping key <%s> failed\n",
> +			       (char *)var.name);
> +		goto out_unlock;
> +	}

[Severity: Medium]
Does create_store() strand an active wrapping key in PLPKS when
plpks_gen_wrapping_key() returns -ETIMEDOUT?

plpks_gen_wrapping_key() only returns -ETIMEDOUT from
plpks_confirm_object_flushed() after H_PKS_GEN_KEY has already created the
key.  Skipping rollback leaves the key active in PLPKS (and still usable
by trusted_pkwm_seal()) without a keys/<label> directory, so userspace
cannot revoke it, delete_store() fails with -EPERM, and retrying
create_store() fails with -EEXIST until reboot.

Rolling back via plpks_revoke_wrapping_key() and plpks_del_wrapping_key()
on -ETIMEDOUT, as done for wrapkey_key_add() failures, would avoid leaving
an unmanageable key behind.

[ ... ]

> +	rc =3D plpks_init_child_kobj(wrapkey_kobj, &wrapkey_ktype, "wrapkey");
> +	if (rc)
> +		goto out_put;
> +
> +	wrapkey_keys_kset =3D kset_create_and_add("keys", NULL, wrapkey_kobj);
> +	if (!wrapkey_keys_kset) {
> +		rc =3D -ENOMEM;
> +		goto out_put;
> +	}
> +
> +	rc =3D wrapkey_populate_keys();
> +	if (rc)
> +		goto out_unregister;
> +
> +	return 0;
> +
> +out_unregister:
> +	kset_unregister(wrapkey_keys_kset);
> +	wrapkey_keys_kset =3D NULL;
> +out_put:
> +	kobject_put(wrapkey_kobj);
> +	wrapkey_kobj =3D NULL;
> +	return rc;
> +}

[Severity: Low]
Can the wrapkey_sysfs_init() error paths leave /sys/firmware/plpks/wrapkey
exposed with wrapkey_keys_kset set to NULL under
CONFIG_DEBUG_KOBJECT_RELEASE?

After plpks_init_child_kobj() registers wrapkey_kobj and its create and
delete attributes, both failure paths jump to out_put and call
kobject_put(wrapkey_kobj) without kobject_del(wrapkey_kobj).  With
CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_release() defers
kobject_cleanup() and sysfs removal by 1 to 4 seconds.

Because wrapkey_sysfs_init() runs at machine_late_initcall, a write to
create or delete in that window reaches kset_find_obj(wrapkey_keys_kset,
...) with a NULL kset and triggers a NULL pointer dereference on
kset->list_lock.  Calling kobject_del(wrapkey_kobj) before kobject_put()
once plpks_init_child_kobj() has succeeded removes the sysfs entries
synchronously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216105019.9818=
23-1-ssrish@linux.ibm.com?part=3D9

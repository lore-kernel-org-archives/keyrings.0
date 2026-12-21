Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845298;
	b=YITHqes1BTrlFld4QbX6ORjdJyQFi+q038J5YgYC1hEKd29M4ZQdOZiIi8HWyfbHxjf1
	 TA6ggpJeXzPkhHDmsD6DNkPXBhD/nGpwLSUEgA+KWb8gm3NDSGITGdtlBmR1SMj65GT6B
	 fNfoN5tLeIDn6FhhaXNhCRSlMb0A4qHPdSVcD9eqGN2Ycf79erpIGsiNeUvAJ8vNXulMR
	 OiIhGMQAtc7/rXalqEgR8BqAN7P0MmIGwUFWiWa+5f2CVNZECnz97JpDp0ODTaMS6sO5r
	 JHeIgHgVJa6ONX1sJNLetawOpN8te/wXurLi/MlYYfv+BlcSb9QS+XGslp+B7DhCsVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VaX4hNUre9ts11cMsdADPOdij7jtzzjwv7LGOEK0JoM=;
	b=viIMFesmbDIsFBr/PPeQTvhsir0jSnoNT9M1Vx6hXpHonAxhOxBDarspnB98l1fqFrZ2
	 5enHTmp92pA4ew3EVkzJ341sf5hzslkjvd4qr7pknq0pwd4wKAiAfp5fVRIje+qW6Efay
	 m+BMTkG0BgIGPuyPQqsxLMBYLD4ocfUbBRYdEL0ItLxFmEJdtWbOHBcNHcbv9MHgdzFbz
	 N0ZaaQ28h14BxKEsDLsKRkHgL6hXwa18NmU12VybaqjQYOo2IHxsddeAz60xZh5WOBvKe
	 B165jFy4TX+/Xbyg1tM/lqTpM1U9Eflh6b2UOnKgDY6IX0jyKmB1l2pnxs/JQIN5d+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJVRVmyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A81E606A334;
	Mon, 21 Dec 2026 09:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJVRVmyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777181F000D9;
	Mon, 21 Dec 2026 09:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845298;
	bh=VaX4hNUre9ts11cMsdADPOdij7jtzzjwv7LGOEK0JoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YJVRVmyEO5AL+F28Yfhmy2b+6A2AbWR0pQwh4TwDsa8juvFi1DeSQP+mzdwv7fm6k
	 im5f0BCmN2W+k1TpKLkp6f95kWx16Mhf9jSDX9Pzp6LbD5a/RZPcKatr0GSyzE3407
	 ZFD9nDBgOnveKOOUrcvGEY9J3L96KpItCcySkaV5V2GFHvtDECgonJzrNMT+IQJme8
	 QBjnVpvKSQ0UwSs69r4j/WrxorR/XPZJNvIT5Odz5uS/YyKp6ayY602FATpQm+QZBU
	 eKUQpJtINTqAVVW3rxyoo9kZZcV9ZFlXi7pS+zkXAX6BItn5tgwSqoftsfpbkQMAK8
	 JKnFpJIixrv4Q==
Message-ID: <sashiko-outbox-281338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 9/9] pseries/plpks: expose PKWM wrapping key
 management to userspace via sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srish Srinivasan" <ssrish@linux.ibm.com>, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu, James.Bottomley@HansenPartnership.com, jarkko@kernel.org, zohar@linux.ibm.com, linux-security-module@vger.kernel.org, nayna@linux.ibm.com, rnsastry@linux.ibm.com
In-Reply-To: <20261221090402.848667-10-ssrish@linux.ibm.com>
References: <20261221090402.848667-1-ssrish@linux.ibm.com>
 <20261221090402.848667-10-ssrish@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 09:28:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pseries/plpks: wrapkey_populate_keys() omits PLPKS_MAX_NAME_SIZE
  check
--

commit 96aef15da2ca8c4bc851863ff2407ababb39db82
Author: Srish Srinivasan <ssrish@linux.ibm.com>

pseries/plpks: expose PKWM wrapping key management to userspace via sysfs

This commit adds a sysfs interface under /sys/firmware/plpks/wrapkey to
create, delete, enumerate, and query or change the revocation state of
user-created PKWM wrapping keys.

> diff --git a/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c b/arch/=
powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
> new file mode 100644
> index 0000000000000..086f8d1f0b271
> --- /dev/null
> +++ b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
> @@ -0,0 +1,410 @@

[ ... ]

> +static int wrapkey_populate_keys(void)
> +{

[ ... ]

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

[Severity: Low]
Should wrapkey_populate_keys() also check for namelen > PLPKS_MAX_NAME_SIZE?

plpks_get_object_labels() bounds returned labels only by
PLPKS_OBJLABEL_BUF_SIZE, and _plpks_get_config() allows hypervisors with
maxobjlabelsize > 255.  If a pre-existing object has an alphanumeric label
longer than PLPKS_MAX_NAME_SIZE, wrapkey_key_add() still registers it.

Every operation on that sysfs entry then fails permanently: state_show() and
state_store() return -EINVAL from plpks_read_var() and construct_label(),
and delete_store() returns -ENAMETOOLONG from wrapkey_prepare_var(), leaving
the directory undeletable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221090402.8486=
67-1-ssrish@linux.ibm.com?part=3D9

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360936;
	b=wgcwb9IvfdLb9WURlbFI850YFTklvchmjReTAYDP2BtIduN0gN30kAo6Fl7C9LK9UwIX
	 s2LJEEQs7adZwiSH3L+jt0zS9ZhjcKmilnL+MAf/f8Ieh1tGLUPM0cBcN/QsQqcFtouwX
	 sQ83VYYWLEf+TDuKNf+/3uU5YTeFh4BmX2IuILjywsIdHcBC0AWgcrmuDs+2VP1hTdQUd
	 HhmMDxBibzutSLw+LlQuh1MLln9RNckmJwjBo7FUofxC0fDhLCKPCdl1HfrEgcV6GY/aI
	 /0Pzuurx8n5sWfN3+cCZxerY6923gshLUQPO7L/sq0OlQW9XsCRJ95p8xkmrCTJYHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UtnzGzGU4ZRGxCF8m6mWplFUvZaznZR33+pCwdAxm9U=;
	b=47kpRZGcvhuvv8d3KLQc6VfLUyTcLR4T8dZWK/97sZIPqvcuLsy3CD/HFwqWUX+rZIuE
	 sa9f8lkIDritFZY1OuiHlEXYel0BrfYXwaeLmDgZ2h5Nbl6fscKTTX/py0tQHpPEuaEkm
	 OuaYrvFOhyv+K5Fmo8tRQFGR9XcUY3U89k2S/sscbn9h96V0YjVB9OY5WB4e1Pl6IiT+m
	 GWmrxM57lYI2MPDTQyxx+kWb4LIXZfLIyUb4FS062Wi10z2qtT3Pb+EbUKPpwEqHaAn50
	 XDMDAZzvs8ClQ47ekz8ljDm3m9MelOg41AHTkfI4GQi7cXjQX/20gwqbGtNuIULLkKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBAGUaav;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB38606A31D
	for <keyrings@vger.kernel.org>; Tue, 15 Dec 2026 18:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBAGUaav
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4051F00936;
	Tue, 15 Dec 2026 18:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360936;
	bh=UtnzGzGU4ZRGxCF8m6mWplFUvZaznZR33+pCwdAxm9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OBAGUaav/IJBAsGAm2CT6frutPZAEN8/rRH+ylYl+LXEnbRLhDxo+jiB002LdFqO+
	 LjOAjmiN2IEtuXyVGsjH80EuDW9tq/ILqPUSnd8p2s/MP5KI1toN0Nnf1NnpWiDAX/
	 +gVSnMB4CkHlXY287BfWvZnarITJ0hA4jHbOHd6TCK4qiN9W7W9tDkcTMz9zJyw4QE
	 nsWDOZA2ZWCszJmu1ldp5EAOe302WA/vc0pYzRU8aNa4aG45N4BTu4qx0PJtiHV9Xb
	 wkG9TtqtaUF5jwgqICkOrpXNgSZ1GUHLVgi5Rm+nNU3ZgrQQsjAj5fotCTUMkIsjki
	 oSyqaenrTwdpQ==
Message-ID: <sashiko-outbox-271289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] KEYS: encrypted: Add soft dependency on aes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Volker Diels-Grabsch" <v@njh.eu>
Cc: "Mimi Zohar" <zohar@linux.ibm.com>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Eric Biggers" <ebiggers@kernel.org>, keyrings@vger.kernel.org
In-Reply-To: <ayGKzOJxIhg_xBmg@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
References: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
 <ayGKzOJxIhg_xBmg@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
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
Date: Tue, 15 Dec 2026 18:55:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] keys: missing Signed-off-by trailer in commit message
- [Medium] keys: encrypted: MODULE_SOFTDEP omits ecb needed for generic
  cbc(aes)
--

commit cebd61979692fcbe4d74deead5c49fc25349c45e
Author: Volker Diels-Grabsch <v@njh.eu>

> KEYS: encrypted: Add soft dependency on aes
>
> [ Not in mainline yet, so there is no upstream commit id to give here.
>   This is the 6.18.y version of the mainline patch with the same
>   subject, to which this mail is a reply. Please do not apply this
>   patch before that patch has been merged. ]
>
> init_encrypted() allocates "cbc(aes)" and fails the module init if that
> does not succeed. With CONFIG_CRYPTO_AES=3Dm the cipher is in aes.ko, and
> because it is looked up by name, neither modules.dep nor
> modules.softdep says so. The crypto API falls back on request_module(),
> which cannot help where modprobe or aes.ko is missing, as in an
> initramfs or guest image whose module set was computed ahead of time:
>
>   (aes not loaded yet)
>
>   # echo /bin/false > /proc/sys/kernel/modprobe
>   # modprobe encrypted-keys
>
>   trusted_key: encrypted_key: failed to alloc_cipher (-2)
>
> With NVDIMM_KEYS enabled, libnvdimm needs key_type_encrypted, so it
> cannot be loaded either, nor can nd_pmem, nd_btt and virtio_pmem. A
> pmem device is then unusable although no encrypted key is involved:
>
>   libnvdimm: Unknown symbol key_type_encrypted (err -2)
>
> Add a soft dependency on aes, so that modprobe loads it before
> encrypted-keys and image builders that follow soft dependencies include
> it. Tools that read only modules.dep are not helped by this.
>
> Backporting note: before commit
>
>   20df21a482aa ("crypto: aes - Add CBC and CBC-CTS support using library")
>
> in v7.3, the generic "cbc(aes)" was built from the cbc template, so
> v7.2 and earlier need "pre: aes cbc", even with
> CONFIG_CRYPTO_AES=3Dy. That is how the problem was found, in a 6.18 VM
> that could not use its virtio-pmem device. This patch applies to those
> trees unchanged but does not fix them. 7.3.y can take it as it is.
>
> Tested in QEMU (x86_64) on v7.4-rc7 with CRYPTO_AES=3Dm: the commands
> above fail without this patch and succeed with it, and virtio_pmem then
> loads as well. dracut 060 puts aes.ko into an initramfs for virtio_pmem
> only with this patch. With CRYPTO_AES=3Dy the problem does not occur.
>
> Not tested on real hardware or on other architectures.
>
> Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
> Cc: <stable@vger.kernel.org> # see patch description, needs adjustments f=
or <=3D 7.2
> [ 6.18.y: declare "pre: aes cbc", as described above. Both names are in
>   one MODULE_SOFTDEP() because kmod 31 follows only the first softdep
>   entry of a module. ]

[Severity: High]
The commit message is missing a Signed-off-by: trailer, which is
required by Documentation/process/submitting-patches.rst before a patch
can be merged.

> diff --git a/security/keys/encrypted-keys/encrypted.c b/security/keys/enc=
rypted-keys/encrypted.c
> index babd9171b00d6..62913da425f5a 100644
> --- a/security/keys/encrypted-keys/encrypted.c
> +++ b/security/keys/encrypted-keys/encrypted.c
> @@ -1007,3 +1007,4 @@ module_exit(cleanup_encrypted);
> =20
>  MODULE_DESCRIPTION("Encrypted key type");
>  MODULE_LICENSE("GPL");
> +MODULE_SOFTDEP("pre: aes cbc");

[Severity: Medium]
Does this also need ecb in MODULE_SOFTDEP for generic cbc(aes) on 6.18.y?

In 6.18.y, crypto_cbc_create() calls lskcipher_alloc_instance_simple(),
which looks up an lskcipher for "aes" and falls back to "ecb(aes)" when
only a legacy CRYPTO_ALG_TYPE_CIPHER like aes_generic is registered:

crypto/lskcipher.c:lskcipher_alloc_instance_simple() {
    ...
	if (err =3D=3D -ENOENT && !!memcmp(tmpl->name, "ecb", 4)) {
		err =3D -ENAMETOOLONG;
		if (snprintf(ecb_name, CRYPTO_MAX_ALG_NAME, "ecb(%s)",
			     cipher_name) >=3D CRYPTO_MAX_ALG_NAME)
			goto err_free_inst;

		err =3D crypto_grab_lskcipher(spawn,
					    lskcipher_crypto_instance(inst),
					    ecb_name, 0, mask);
	}
    ...
}

Because CONFIG_CRYPTO_ECB is tristate and crypto/cbc.c has no softdep on
ecb, building with CONFIG_CRYPTO_CBC=3Dm and CONFIG_CRYPTO_ECB=3Dm leaves
ecb.ko out of an initramfs.  init_encrypted() -> aes_get_sizes() then
still fails with -ENOENT when request_module() cannot load it.

Adding ecb to MODULE_SOFTDEP here (or declaring MODULE_SOFTDEP("pre: ecb")
in crypto/cbc.c) would cover this case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ayGKzOJxIhg_xBmg@61=
53f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu?part=3D1

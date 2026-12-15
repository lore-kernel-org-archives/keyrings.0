Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.10.199.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360336;
	b=qnF0IBwXFuUj6OukETSiszfFn8A3cyLHg4ZFgZSD4ahjwlKj8068xilpRpQGVLDJyb58
	 1/K9F5KsEHmWhqWAR5ldUuofrCF3aRtAtZ0dYYGz07Ouxv0rp4oxkwIy/bfLhyc7V0BEc
	 Fxk813ghII7qtXcjFxJO56MSdXSZxjuU0cu++6UxMEQ6BIGyzX2JZecy/ovqvQPWPTt3a
	 Y5BBuKGuXld3/kKMxK23x0A3XCM5ZbO8+MOg6V+axv48kpOPEN9U2r+F4IPXhaCSNDcg+
	 FZfJ6RVDagWtjfcc0E8yZ2hpK+b6TvgfaozL+0j2OddveO0VtFJpwz4Vd07TXJQ2+Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360336;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zaPfyJz+cOJa6dVogLhAW400x2dK//czKfVSUvA0pt4=;
	b=LTzq+30W6YSMc5m5JCmLXTIt7Sz3mLTtVITBPwy6qtEVhuJLcRKxW94OeWQkwmI6kzqq
	 5C9Qtv5j/rNNN5CV8/YEP4mdE88SFo4kEpBaxM25eAB9hLCvx5tUQX9RZ8zqlxn2aYGGG
	 CBYdFXb308HqWmYcZN5IfcceTVXqlGzJVoZEl3HG2tMZfAdQWzCrrwWsqf3mWMGxT7GjG
	 7ts2fZNCZTYHuvjwvkz448rAG4cqNIaww1MKmQqPzcFYhx7rJ8lc7SJ0nG/bciAr1cF6w
	 XqP6aVJO+8MKyg9n/VahCNR1nueRIqbx6J4MhdpLdqn4e0gkky2i/d5by/qwNZ9HRGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=njh.eu;
	spf=pass smtp.mailfrom=njh.eu;
	arc=none smtp.remote-ip=85.10.199.6
Received: from mail.notjusthosting.com (mail.notjusthosting.com [85.10.199.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D6C606A31F;
	Tue, 15 Dec 2026 18:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=njh.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=njh.eu
Received: from dynamic-2a02-3100-1ace-8b00-f606-adec-f3fd-b6f9.310.pool.telefonica.de ([2a02:3100:1ace:8b00:f606:adec:f3fd:b6f9] helo=vlap)
	by mail.notjusthosting.com with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.89)
	(envelope-from <v@njh.eu>)
	id 1xdXWm-0003eY-Re; Tue, 15 Dec 2026 19:45:32 +0100
Date: Tue, 15 Dec 2026 19:45:32 +0100
From: Volker Diels-Grabsch <v@njh.eu>
To: stable@vger.kernel.org
Cc: Mimi Zohar <zohar@linux.ibm.com>, David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org,
	linux-integrity@vger.kernel.org
Subject: [PATCH 6.18.y] KEYS: encrypted: Add soft dependency on aes
Message-ID: <ayGKzOJxIhg_xBmg@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
References: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>

[ Not in mainline yet, so there is no upstream commit id to give here.
  This is the 6.18.y version of the mainline patch with the same
  subject, to which this mail is a reply. Please do not apply this
  patch before that patch has been merged. ]

init_encrypted() allocates "cbc(aes)" and fails the module init if that
does not succeed. With CONFIG_CRYPTO_AES=m the cipher is in aes.ko, and
because it is looked up by name, neither modules.dep nor
modules.softdep says so. The crypto API falls back on request_module(),
which cannot help where modprobe or aes.ko is missing, as in an
initramfs or guest image whose module set was computed ahead of time:

  (aes not loaded yet)

  # echo /bin/false > /proc/sys/kernel/modprobe
  # modprobe encrypted-keys

  trusted_key: encrypted_key: failed to alloc_cipher (-2)

With NVDIMM_KEYS enabled, libnvdimm needs key_type_encrypted, so it
cannot be loaded either, nor can nd_pmem, nd_btt and virtio_pmem. A
pmem device is then unusable although no encrypted key is involved:

  libnvdimm: Unknown symbol key_type_encrypted (err -2)

Add a soft dependency on aes, so that modprobe loads it before
encrypted-keys and image builders that follow soft dependencies include
it. Tools that read only modules.dep are not helped by this.

Backporting note: before commit

  20df21a482aa ("crypto: aes - Add CBC and CBC-CTS support using library")

in v7.3, the generic "cbc(aes)" was built from the cbc template, so
v7.2 and earlier need "pre: aes cbc", even with
CONFIG_CRYPTO_AES=y. That is how the problem was found, in a 6.18 VM
that could not use its virtio-pmem device. This patch applies to those
trees unchanged but does not fix them. 7.3.y can take it as it is.

Tested in QEMU (x86_64) on v7.4-rc7 with CRYPTO_AES=m: the commands
above fail without this patch and succeed with it, and virtio_pmem then
loads as well. dracut 060 puts aes.ko into an initramfs for virtio_pmem
only with this patch. With CRYPTO_AES=y the problem does not occur.

Not tested on real hardware or on other architectures.

Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 7.2
[ 6.18.y: declare "pre: aes cbc", as described above. Both names are in
  one MODULE_SOFTDEP() because kmod 31 follows only the first softdep
  entry of a module. ]
---
This is an advance copy for 6.18.y, sent as a reply to the mainline
patch so that both can be reviewed together. Please do not queue it
before the mainline patch has been merged. I will then reply here with
the commit id, or resend with the "Upstream commit" line filled in,
whichever you prefer.

Tested in QEMU on v6.18.68, with CRYPTO_AES=y and with CRYPTO_AES=m:

  unpatched:             fails as shown above
  "pre: aes" (mainline): fails with CRYPTO_AES=y, no cbc.ko
  "pre: cbc":            fails with CRYPTO_AES=m, no aes_generic.ko
  "pre: aes cbc":        all modules load

dracut 060 puts cbc.ko into an initramfs for virtio_pmem only with this
patch.

<Result on the NixOS 26.11 guest (6.18.67, CRYPTO_AES=y, CRYPTO_CBC=m)
where I ran into this.>

If the mainline version has been applied to 6.18.y by the time this is
picked up, the equivalent change is to turn "pre: aes" into
"pre: aes cbc".

This covers 6.18.y only. encrypted.c allocates "cbc(aes)" in the same
way in 6.12.y and older, but I have not tested those trees.

Tool use: as described in the notes of the mainline patch.

 security/keys/encrypted-keys/encrypted.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/security/keys/encrypted-keys/encrypted.c b/security/keys/encrypted-keys/encrypted.c
index babd9171b00d..62913da425f5 100644
--- a/security/keys/encrypted-keys/encrypted.c
+++ b/security/keys/encrypted-keys/encrypted.c
@@ -1007,3 +1007,4 @@ module_exit(cleanup_encrypted);
 
 MODULE_DESCRIPTION("Encrypted key type");
 MODULE_LICENSE("GPL");
+MODULE_SOFTDEP("pre: aes cbc");

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.43.0


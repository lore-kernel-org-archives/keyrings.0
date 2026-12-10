Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938370;
	b=5sGJWq0vKYuvjxNhPa0oKTwpCHcm/+UV56ye6y/M0Li4ZpNza7zoXJkdw+i7xnSVnMoV
	 KqXV1QVsZ/M4u7CSrHYWLISks5aQHnmIQVor2gKHoA4KXz093qhl+LPUgo4a4GX2UGcR7
	 9a9ubrGHj4nWiydN6SzM+Dh1bjwaX+HNJbnt5ZLN1DGM3e23iak+G53y3AHTp633u6hzM
	 Ciw29rYVYQRn1CtLU9QtWkq+That5F541jrFfsiZvZ3GXWbxnkVa2j8MRRS0ByjmzW4J5
	 8G8VO33jrG4MDbfpAfONybng9WDV9zTNcZm3Z72wkC+GLQ66KkE4mLQJPjMfRChCCaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938370;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=txyoM4kaDbE8H5s8VISgyfC/rVlmeZvVRYA5pjAFWgI=;
	b=kppg9ia0VgYieRH970RnRthGiMV9Crxr8P6qU0Xv0ABej+PQQkCEgFNq97rIYJjiUADy
	 rYoum5XuoVyqPAdb3MUYOiizevsKT7ax6/IM6k3Ve+Hsz0ze+KqpXLObV1rXFAqLlVwPs
	 zgm7YA01PhVNQrGxMoPSOYxgCh3XAjhoV1zwiq15eljvO3Uwg7yq5nT0+LNUwqCK9xlaJ
	 PQQQshrJHa1QJOis3ClnGLlrhj90bfXQsfTWEwcC1LEZE4V9/rbWnu+5v/ecICqpolKsM
	 XWFUw4Ajn0FswSS0zkuqQDF8t8/AWrOcGLnWD11d+DOVTKT3yjjsiHYcHRLMjQUTTWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8g3Sumw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF1D606A31A;
	Thu, 10 Dec 2026 21:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8g3Sumw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A59D1F0092B;
	Thu, 10 Dec 2026 21:32:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938370;
	bh=txyoM4kaDbE8H5s8VISgyfC/rVlmeZvVRYA5pjAFWgI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d8g3SumwlNeOislZJfGKa3utqkSggBDABRKT34Y9vaDx/TWZBJNHJWdqcFgP2nqq1
	 gRZ44YaL19BmRgeG+xzg4alcp9BkONGlvKJh7Yy6LFHowUz4G16PVk4lHoo4umK2ns
	 MbhB2U5/4YCIVwbs8fSls8jwlh1BFoKG9Fx+ygPCjSFNV+B/jvr5QOEZXqL9c/xysP
	 yXEWu7cchUCVYRe+Nl9go0R+eBG8WxhkWt10n//0hOp6iG/5WKt0/HfIDfE6hnYEzU
	 cTLakog7oErvjdmGhphgIZvT6lwXUnFB8zDtHiNfysuKjyTS+ojgRv1pS+POzRPqeR
	 VeU7eETTFWJhQ==
Message-ID: <sashiko-outbox-262102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KEYS: Refund link quota in keyring_gc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrii Tereshchenko" <opensource@andrii.net>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>
Cc: "Paul Moore" <paul@paul-moore.com>, "James Morris" <jmorris@namei.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <e4878798-3b3a-40bc-868e-951869cd5ecc@mid.andrii.net>
References: <e4878798-3b3a-40bc-868e-951869cd5ecc@mid.andrii.net>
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
Date: Thu, 10 Dec 2026 21:32:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] keys: keyring_gc() races with final key_put() causing double
  quota refund
--

commit 2e0ad02990c5ecd94c565b4084f57b93c37ad204
Author: Andrii Tereshchenko <opensource@andrii.net>

KEYS: Refund link quota in keyring_gc()

This commit updates keyring_gc() to call key_payload_reserve() after
assoc_array_gc() so link quota for removed dead keys is refunded to the
keyring's owner.

> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index 357f563608105..79625bb311185 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c
> @@ -1766,6 +1766,8 @@ void keyring_gc(struct key *keyring, time64_t limit)
>  	down_write(&keyring->sem);
>  	assoc_array_gc(&keyring->keys, &keyring_assoc_array_ops,
>  		       keyring_gc_select_iterator, &limit);
> +	key_payload_reserve(keyring,
> +			    keyring->keys.nr_leaves_on_tree * KEYQUOTA_LINK_BYTES);
>  	up_write(&keyring->sem);
>  	kleave(" [gc]");
>  }

[Severity: High]
Can this race with the final key_put() on keyring and refund its link
quota twice?

key_garbage_collector() invokes keyring_gc() without taking a reference
on keyring->usage.  Meanwhile, the final key_put() subtracts the full
key->quotalen from key->user->qnbytes without holding key->sem and leaves
KEY_FLAG_IN_QUOTA set:

CPU0 (kworker)                    CPU1
key_garbage_collector()
  test_bit_acquire(KEY_FLAG_USER_ALIVE)
  spin_unlock(&key_serial_lock)
  keyring_gc(keyring, limit)
    down_write(&keyring->sem)
    assoc_array_gc(...)
                                  key_put(keyring)
                                    refcount_dec_and_test(&key->usage)
                                    spin_lock_irqsave(&user->lock)
                                    user->qnbytes -=3D key->quotalen
                                    spin_unlock_irqrestore(&user->lock)
                                    clear_bit_unlock(KEY_FLAG_USER_ALIVE)
    key_payload_reserve(...)
      test_bit(KEY_FLAG_IN_QUOTA)
      user->qnbytes +=3D delta      <-- double refund

Because key_payload_reserve() only checks KEY_FLAG_IN_QUOTA, it subtracts
the removed links' quota from key->user->qnbytes a second time.  If this
drives signed user->qnbytes negative, unsigned promotion in key_alloc()
makes every later in-quota key allocation for that user fail with -EDQUOT.

Pinning keyring with refcount_inc_not_zero(&keyring->usage) across
keyring_gc(), or clearing KEY_FLAG_IN_QUOTA under key->user->lock in
key_put() and re-checking it under that lock in key_payload_reserve(),
would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e4878798-3b3a-40bc-=
868e-951869cd5ecc@mid.andrii.net?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507724;
	b=1D8wspnNq74B8kOB2j3We2ofOx2hXGXGNioZS4CifVpjJGPiAt9wEV4P1Zgfe8pzY8r1
	 kg5WroGEGvP9JsPeYwrKs7f9TE6e9gpGoHBuU3Mk6Dotza8jTgKDEQOoKT5uZuo2IyOta
	 BCjoiNMypwobmqOCfxvtZV+tn6xBJBZ7o9Hzl8hfSxRhmK8joOo/0Ms6iCCvloMuz4Bmc
	 doKlL8mNeVURuQyWmezh5cxwcS1jivltEaQZaQfFVFLazebhH2ts9VuU2d9u3POTOvKR9
	 z3oIoLph11QP0dLJJKRc6MPAOtEcgxbUU05S8Pi4ct9BNF0JykUOkrLQSROzlMfARsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iRoZ5UVTl7SaquPTNss0qKXy7Fd5f/EwPRzayixd8VI=;
	b=Pi8KrXIU6p6OuKTggbAFPK5CJEatNhNWevT0tsgcGKIicxfdIE8EjDUvR9rZ8m00K0kM
	 j7QUNs3UG+oaLaoAyjKDnHRHOFtALv7LxV92EGdN7fppv9kkeb6toFxPbsyXn2VWKF7e6
	 OKH0VhIpMy1p09zOICLkW0jr7KMasKDybZKmOD/r+nXQeNrJVfynbmUCQKB31JHOkI1bC
	 fWo3zYGdwn9lejzQgsV6js7GdKyKtb0ENBMK2Z8XdUK6VketR537im8dxfn9p+sudBjkC
	 zJsJ3el1e/8diq/5eNDFSXABVW1Kv4SW4E2jCHgJYj7AzUO6Tx1+kI246/Yc7I7yjNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZRF+zVz;
	arc=none smtp.remote-ip=74.125.230.137
Received: from mail-qv2-f9.google.com (mail-qv2-f9.google.com [74.125.230.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83732606A33A
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 11:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83732606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZRF+zVz
Received: by mail-qv2-f9.google.com with SMTP id 6a1803df08f44-92114c502cfso2724986d6.0
        for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 03:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507723; x=1798112523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRoZ5UVTl7SaquPTNss0qKXy7Fd5f/EwPRzayixd8VI=;
        b=gZRF+zVz36EKaQH5xFB93FddeAbrDYHIiIglhm8OG0ZGstpWyzIYlISMsXIv1WeNit
         K2PDRTOXG/pMOzW4QUdVRimjw5fppT3kQTvNhh8BuRa2U6IbnDRjPRnJNXopFeyG/YgL
         kx1uRSgKDY4svgtwDABaaSYxqhQ06SfJuKyojIJOXW2mqzDRPAMiVDpqkJIyXwSX2y2w
         KHr9TdjanX9TR0zNGeQaRyXw3eNakyDaXYfzAGmd6Am2G45MVoxW09D2b5aq7DWkvcQo
         pieBkjUhTR6/3msqWO7O47p1lkiVyfjF6EnL5ttzUg8ezavnhJs3TgY0P1RRHX0rjwW3
         NKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507723; x=1798112523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iRoZ5UVTl7SaquPTNss0qKXy7Fd5f/EwPRzayixd8VI=;
        b=bGtGceL9Cd3QqOos9/97l0vLIQp9NGpLJrd2yit7r1nIWhcqyx3uEGGk2ALoyA021F
         Eitoo/cxhW/kqRDgQ+j85n7ek5Y9UNJh3gVD8jJeE8/rCdct3uUo5iooL01dKBQ0LqKc
         0Db/jWF6N6fV57nNS196LHlXDTvJZlyBEMKfv1775AcnBYRJsYdImh7snbJvqzVVZQpw
         jxnnxSIyHPUVpYCzy9EQBKzQV+MB5Ly9DTofvHpfoRij+1XprGrKKS+SkF7kbH92oeov
         mo7NQjKI8a/BPo/6E83PeaJim4neEY7YsQ8k5FmAiIgnTcnzthTEWbcHAs4QyX7hSSR1
         l0Hg==
X-Forwarded-Encrypted: i=1; AL+hErEkAJpjbIONbAWT9WyQVCShmcTEiLDTqmDKTvRJqJ8J12LNiMbL7m7GK3bqPSK7Q//tLSCv6sRXhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUU5G4iCvbcwq7GLW2+0O2KT3eefJQ44uyC0uP2Xp91WvnBZ5O
	4CPRMN5Lrnbe4UbZTg5IFmliAViPYWxz0/Bfotm7kXmAwFNc98eYErrY
X-Gm-Gg: AZFdTZfvljltcKRrKTxAj4+Fp3jp4ZPAmKlP53D+efUIPJBZak7IGgg2MmnSh4lff2B
	f3Wd2CpjqM0/xcV50fKTE8DuNkZESQLeja8vMcWRmwiuEAmG8qFsWl7772OVkW5+z3yoaT6XK6S
	T2xyJPtCBqL3YcpBJHaNXxPXc6zCR3Ry3q6zcD1c29Ax62wHRSTQV4kqdW+lmPq9QvgfhFW1sI1
	TFhOymlK8RFZNngw8f5OHE/kNh5jFOCtUuAyIO+i88qukw66Grv0qDTqebym9Lb/Hf9COVET5qW
	ipYVSHBgRBJ3+WGxcL63M27HXVia7Sc5HMAzRNdBG3iGyfBrIf8DEQzWQbwLALccsqFzAZdJW0U
	tUw+4dsTK+OT0TJccj/WdsLD75NsCYQzoXOti1E4v4vS3kw3xnnR9wO1XnU3ZseOZCE9Gxl7p/k
	Jfs+4CtGbkHFRXIwF1HCD07sIRHotbuym+h8aat3tntiO6uG0QJ27ruI8qIN6/n67TvgNejlhjA
	lKvgCMjrlsHOTfHXLnXjCWPP0cwfpkFY4RR72/TxXsjyJEyqGko4sNhSgPXudDFYe8au7LS9qZt
	6kTJsOsan5Mottz1/nMSv+t9fzoQTSKVn5khWaGrHiZFBWCH6EWdXBwd
X-Received: by 2002:a05:6214:4610:b0:924:54c7:9e6 with SMTP id 6a1803df08f44-92454c70a9cmr18967536d6.20.1797507723468;
        Thu, 17 Dec 2026 03:42:03 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3fafsm42390216d6.13.2026.12.17.03.42.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:42:03 -0800 (PST)
Message-ID: <91f707b5-8328-4ba3-b3d5-0f8ecc19e841@gmail.com>
Date: Thu, 17 Dec 2026 06:42:01 -0500
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 08/11] nvme-auth: switch to use 'struct key'
To: Hannes Reinecke <hare@suse.de>, sashiko-reviews@lists.linux.dev,
 Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-8-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273536@kernel.org>
 <19cf60b9-53a8-4cc6-88d2-800df9e98806@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <19cf60b9-53a8-4cc6-88d2-800df9e98806@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 05:29, Hannes Reinecke wrote:
> Obviously. Dropped 'user_revoke()' as it'll interfere with the intended
> key usage.

I tested this on v10. Without user_revoke(), a revoked key still
authenticates: connect with kxchap_host_key=, revoke the key, reset the
controller, and the authentication succeeds. The same happens with an
expired key and with an invalidated key.

The reason is that nvme_auth_transform_key() only checks
key_is_negative(), which is false in these three cases.

I think these keys should be refused. An administrator who revokes a key
expects that it is no longer used.

I then kept user_revoke() and added this to nvme_auth_transform_key():

                up_read(&key->sem);
                return -ENOKEY;
        }
+       ret = key_validate(key);
+       if (ret) {
+               pr_warn("%s: key %08x not valid: error %d\n",
+                       __func__, key_serial(key), ret);
+               up_read(&key->sem);
+               return ret;
+       }
        key_len = user_read(key, NULL, 0);

All three keys are refused at the next reset, and the crash is gone. A
valid key works as before.

Could v11 do it this way?

For the test I removed the key_get()/key_put() calls in
nvmet_auth_sq_init() and nvmet_auth_sq_free(), because of the problems
that Sashiko reported on 11/11.

Martin

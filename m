Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916367;
	b=qNU8rbEPHEJ5XgWVOfgjCKHbovGDn+jbjis/tmUTtZLQKWD2JsILYpa2YNZQ2rjK5jFQ
	 T6xFLj6VU3TWX0QbAn0WLwkBjHKsBuX1G0LBrSSuUysHbxPjqpUCnVkk534uAIfYjFtlE
	 D/CUHIiM0ynYl+PmIWxSfzCgb+g1MnVVcdy52KJj02y4ddy94em+Mw4S6p5HqBQskd95i
	 UBDuoBRKD5EejO7IStP/l7ZZqPhoXWxfbkM5KuXe+aYMmcGuY0Ozscp0s4MEqb3gfmxJk
	 4fOP2CEngD4BW8nXoJEDlqC0bjdhYc76d3Sa51jy05Sitja/a77Va5HK+PxSQdPQYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
	b=NlI6/kvgxvsvN5GjDxGgCTdGm44OennHI43b8TVt4g+xyTWbSK3z716HG2MLMsdoA/P6
	 6DiPREAT9nZRB15Wc4NZdr44pISz51xEG2F9JKjHrJPaf/+tV6VPcuDlj8fLS+Mgcs54q
	 S0y2C2A97j5FRzH6ZRbguGgnOy1sSCG4bE8O8cwjMgtD+j4+s1lXEtLgR2KBpkRVj9WgD
	 TvlMn9UjGN48AMfrTXR6BjDndgyJU0bwEFzeEC6eZPqkswmqtjDOHGF3XcSyBfwQ6Siok
	 lv5cyqTxfh20aWKVtTZem9EJvEGXFOrjN1mYZdNyWI2GgML41YGmv7K3+ooAcQNIq1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR6DkeyR;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A447E606A325
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 15:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A447E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR6DkeyR
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b4c97d6130so6049887b3.1
        for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 07:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916365; x=1797521165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
        b=xR6DkeyRmHc07pUifKYSmvktDL2s7OJVppAmQHBFBu/Mxh2mKijQLVMdIBITrlzR8v
         wEo+cX03SklF1o0EvyJ03ULEkFzPRymwDXPzN4kb8kx40YP73eLdTgDgVeTLTkvbwjzQ
         l3eQYdj74ihowWXXTRqYFPLLKLPCXr9Wf5XQuvCg7/nv62HNcDRXSSHpd9nihiZ1EvhA
         1OUBMNhzqAc+Wi9/H+tXkGgqsDPxXvTwfYWi25GXTKwQ6V8UCZpS+qG8iw3JNA91h+tR
         1QXtl9cHYCw/A0S35FN1Luecekdz8rRNNfVF2iSKdMKc2ixcLViT6cm4Z74UIoSuv6JR
         kWCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916365; x=1797521165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
        b=Js10LAKYQggeQahBvQBG0/G2uuk8/tr3gmjo3te57ybotozrwV9ZRZIOTpPgp57ofe
         YOcDrsL9Lg62iE6ams5tp1+UydI1cFvDVYn5c66RjAs54M78bPvjnOsZSeCiqfYd/QRw
         eoPrf8T3BayqK1nFMrqv+xHcmNb5iBI4U7oTIQsHaYH5iB2W7FVH+K9fInZTHDg+e1iJ
         /IpXAOaq5WKt4uWdf2mlfSnNw4M65XfL7S707doDxjQFBXcPj7rq33KRamSIajqpNWbA
         Yg/LUwbqFetknVmVlbilbOsXT/NI+RDlRJQGimaps/lq2V7uT2WdNOi4+YniAand53w4
         NPYQ==
X-Forwarded-Encrypted: i=1; AL+hErHJESB8K4VGpiZcFWMtvqwKI9sQrDqgq+q1KKLzTc9cw9izV184nPzsSLFVZs3ijvl+zgDqQ0SmKg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+PgkN4e+IRrnqVel0/rg2Kn6gES8WDqCIb+K/b4jPQG5NUIOLo
	91uWVZoaxP6W+IzzckPFEh5zneSZEeNm+dujQBaMDrGzVNIz/jTz5aVI
X-Gm-Gg: AZFdTZfVPE6+VopJUq3VftMx4PEudQ50ZZu6RB8A0QPQ6ywOGZsPtEG/PRW/AM9XGS3
	a7cS6OcU/euAXFaN5WT5kxE/fp0CVDETVbXDgZ7q21gx5rBGAHCmIaVKFh9iP4OiVHyQ2Emvr5V
	ieduEbgWQqw/nC8hFj6liQJZxlxhtRoe9ezlOkfLX/ZUJiVa7OBn7OMGsb/9CtsP9FITLFXOJ+J
	UmqJTLHshgcf0rS9/qnwuZoRycVuj3urv4LSFbIiZzupg69z4P2MgPvt1AmfNZSJJ3Jr9FXbTM3
	fmTH+WmSVCJUESLor6/HT4cFHBVy0pJaVgF+eLYBljr3ltmfmRWVSvmbPBaRNMacosytxJf1yMp
	bLonRWw4WKj/UGw3CUeJooA9KUM+pze7WKGM5+8XA4r67IdezJ1vaxa1joxTEhBqaXOPG2sV0ay
	dlky2WvosiIbyTqw9P64ZkAGK0KAl10iBivjSgjVrtYGtw04xi5bf/2hGlwG7hm55oaNtJu/tiT
	Os3UF7CD3hnjpRYLveNi3eeB7XQT/nPTuHBrkEehr3/ooXuroUqXiL+XelQaENRDWOi1R7RCH3x
	qV6qcvsiRGvp/Gp1A/Gn/JlnymRp1S9D7Bc=
X-Received: by 2002:a05:690e:12c8:b0:67d:c1b0:5f53 with SMTP id 956f58d0204a3-6802d9747c0mr2612840d50.22.1796916365329;
        Thu, 10 Dec 2026 07:26:05 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadd53esm3020069d50.13.2026.12.10.07.26.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:26:04 -0800 (PST)
Message-ID: <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
Date: Thu, 10 Dec 2026 10:26:03 -0500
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
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 06:15, Hannes Reinecke wrote:
> I don't think that your argument about mismatching semantics
> between the key subsystem and the storage holds here; for DH-HMAC-CHAP
> authentication we only require the key to be present during the actual
> authentication protocol. Once that is done the key itself is no longer
> used, and in particular a removed or changed key does _not_ affect the
> running connection. So lifetime issues are not really a concern.

Hannes,

This is true for the transformed key, but not for the secret (i.e. the
struct key in the keyring).

In v8, nvme_auth_init_ctrl() looks up the struct key once and keeps
the reference in ctrl->host_key and ctrl->ctrl_key until the
controller is freed. Each authentication reads the secret again from
it in nvme_auth_transform_key(): at every reconnect, on the admin
queue and on each I/O queue, and at every re-authentication. Only the
transformed key is freed after each authentication.

So the secret is used for the whole life of the controller:

- keyctl update: the running connection is not affected. The next
  authentication uses the new secret.
- keyctl unlink: the controller still holds a reference. Reconnects
  work.
- keyctl revoke or invalidate: the running connection is not
  affected, but the next reconnect fails.

I would prefer to keep this behavior, because it allows rotation with
keyctl update. But the lifetime of the secret is the controller
lifetime, not the duration of one authentication. The cover letter
should say that.

I found this by reading the code on your dhchap-keyring.v8 branch.
I have not tested it yet.

Martin

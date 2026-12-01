Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796163479;
	b=OiGFolws9vdBHwW4zW12gXxrwDA81pwnijY3gxm+2WfuKbFFHbAk1cX46bwnuxaMAHDK
	 wqfsUNvioks6aFxJPFkBZiS015PoeYUtarvSggPfBfT9JxRSnrK8fjYO0iT8rosXrHv4s
	 AQCicpdAfyD/vBPcfcnfkR8J/zn/pEWJH1SQhKvajfM51cyklAsNO1YN1llGpPHpmaTFk
	 Nxe8kl/c+Ohj9RLFs4HpvqWpAQKK4t9U6ddQTfns1XJNtpPw0X4MVSjv0k+y/H5rcR1Kc
	 oygMdlbkodkk6rBMLNrm+Ir22r7UPuTwaucygjaChUxNW8eBgrpsxYJIEOJTO9E3riQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
	b=HF+5znY20EYLV7/p+miJl70vx0v3tlas+GSJZx9dze4JPpk8JHnx+f3Jp5C7Dwz1CXvx
	 dXs7I+Ye5461Y/uynyWUuO4v6mZ5TyIfz0kWaKUWEScxI3IlBoZK3JoRbQ8/9F2a0pqKX
	 tNL3phgKV4XyuTWiWm4GxxoXa+10WTkVPVhRwzFJENXxsKJAgjtGpOaj2XjUHdzIwx36T
	 uIfJF0b/pNkgeF74LN8rSeFxWtdpYNKCIst1DrHKFXDKFsjVYmucWVBlnU/fcAHL72kHE
	 pSxdGJwsVzxK3GGvWqCLa/h58vJvM0R805bNKVdkcVj/xGL9AYZvvLiLEmCnW+Is0GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK;
	arc=fail smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97830606A327
	for <keyrings@vger.kernel.org>; Tue,  1 Dec 2026 22:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97830606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adef977ad9so92382551fa.1
        for <keyrings@vger.kernel.org>; Tue, 01 Dec 2026 14:17:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163477; cv=none;
        d=google.com; s=arc-20260327;
        b=b0S7LPHGIIieGYCBZpiouStVwEfdvgZzgsrH2a8nKnLtQMvtcihoVXvt/x6+H2YcVP
         09/lypuoABToNDpdvozl4v3HQHyQ51AJczv6VdWbaWL/vfCn1BVKMMKhijLhsQY795oF
         XjP9lKOWxnu0gQkplo5c670sljuxLxIgdXVWBF+aJXsoS8/JvHeBwhREPzsh3UuiddpM
         d+D2AAAQI8Mvnj7k6+UBlRzGbtyqZQd7+R7Mt0a/lmvrsx8/tvpf8v5375u4Ij30xr+k
         VNKtHnC6ccYWgn67d2Qj5+waEHP3gwzMsaSYN6SI0Qjg6pA6bfxEuXQu7mWV4GLEc2NT
         RR7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        fh=b0S3ZlC9MKA7UVwysDRzk0C7TVhsQRCnEB3zzMtNUHY=;
        b=I/RmXPR2gjJ9tZUMKlVSEoznVd/t3h9WqQopFHugd4QOvgTjvcP7+ITN5QHZTuDlwB
         3K4R7ivhXDLcipkkfmQGpBlhrl1JqiAIs+AQxoQdpMaCDjXeTRV2RkO+W8I/OoGTljry
         5hhzZgR6ViJsS8aHcUOm1B+9Y6qyFoh530eR+FnQfXwhAMG/L17FitX9gP6KTpAQ5qpT
         ne/YPMoFa/arORhQq/9kF1r4IYzxoJXgG/zqH0iM6qknlYzxDqUryBc03KI28mbhJzwQ
         PPF6Lrr9uDgLoAFyONKFMyh8Z2fNOjgKgQfszZ6W4J3YosjTsxj39zSWyP+jKOBFd+Zd
         N3UQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796163477; x=1796768277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=K9BFnPDKGjZK0Y6i8iZXxMvtRBcumVRnYNPOkmZKNsYgXssNteIQPNXksdjUzSFTkp
         QGMkyCALqUyRbOLTFImHFSFytZzRl7cX+VLV609lfbN8HNB1p83Wu6V5o1gU1B0e38GJ
         3r1tuH8K7W6bkPOLhGFeabYI9wm+fRq/wCnq/cyRZ9Sad+rRUjYgOFTwr84PlK4VdKAs
         X+CH1B+khviEE6EfkDfkj2MGWzhMg0n6SnzDIIGYdRX9Jk5vaI6kHYXknkPrQwNYTd68
         6/N7AR5wXol0wjb9gTpOu74XB40pPfXxtn0fTl8Cd+p2i3nYcBaJfcVD3GdmejXN8a/e
         kRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163477; x=1796768277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=a7oJfa78/qDd3O4W+wlDE4EmtEhTNw3hDpB58BfAIA3WMnGArHVAwDR36kzWKz/EdN
         L7SGXtHpCjU+QEpj6Swc28cdfynelPGfnEAWMt6yXOjseiiQ9IKBTO99+jADvgft6mVR
         CDdNv754SOwqpg6izx9Vc75A9q7mzvEp8acSRF+HCJHfzAVYpY1SrB8u9B7EVGx4tU8m
         WEsfBm61rXDRJg1ehoxHGQGlY/p574WN7+ncv56bJhWVAuD3tcppg0dIY6vZNH1Qij1t
         DPc8bJHKYes2PZzO9hkxcWuRFRHr9zVYBuBY9rc57+ha0rwoNSLNUnBu0F80j+/cu/2w
         gBFA==
X-Forwarded-Encrypted: i=1; AL+hErHvVJPEin398okifG9U65So5vMzJ109yPRzJ7uFGI7Y2etCRzrWqcZXrXtVnGhVG8UDdsZGODiGwQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/8oAzfOE9XN4MJ3OYoDKjWxp5J6A/qvZje7scZWT+H1opX8HSN
	y+rInHvavUpddCQ9+rPv7LMRAXQcbbMWeRM6JiOkKiYzZWN70vm187l8crkFaKG5pp7IbRCOBPH
	C+5QQA5KdVBqkZF8K26BMZHSXIoQkf766GhPZWMVR
X-Gm-Gg: AZFdTZcQWWeARUf56k9oFxkIqALB5QUt1JY67U40rgGCMvqWfrT7guKSxUdHsA9nX5P
	jwTl3MWKgTBg3qG92YvhaPOPsFf4wCl0WgoHah4vQ7DRtEawhKunPz16rladYVosBAF8al4DsGv
	4fiXtPc63iaret/XZESTS+j3haQfgy9UjM7kHN1Q/Br+caLnR5QRMvNUuSclbZlM1TXIpHkrcJu
	Vu9Ti0TrlHoQpH+2tfYbf2jnMZZGNM3SzBjbT+xK3wLN1PMO1On21nvL69LCE0W0pF6jrJjUP/s
	x6ZSOENmXB4/6j8hgMekDygRBrni//abCPzCZ+92uACCt6UALOTxXAjox4u1Y7DOtYQ5jsgwCrE
	TSgm9G4EYn8j/XqrHmeTpWlBA0Sx0hPfTTg==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11593576e87.11.1796163476409; Tue, 01 Dec 2026
 14:17:56 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
In-Reply-To: <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Tue, 1 Dec 2026 14:17:43 -0800
X-Gm-Features: Aa3M54rwqWNHHomGED6PL9OOiKf3mzRzZcduQj7JRPZu_gNsgdysdvmxFfv5SCg
Message-ID: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>
Cc: selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > when unsharing userns goes outside LSM (because there is nothing in
> > the hook that indicates that userns is being unshared, so it can't go
> > in commoncap).  Apparmor implements it by only allowing unconfined
> > tasks to do it (and apparmor devs are welcome to change this policy if
> > it becomes useful).  selinux adds an actual new policy
> > PROCESS2__CLEAR_NNP.
>
> Sounds decent. It's fine to add the hooks later.
> Send that soon if you can. That doesn't need to hold up the other stuff.

It's sitting here, with apparmor and selinux hooks and a test case
(AI-written) that passes:

https://github.com/amluto/linux/tree/clone_nnp

(The code is drafted partially by AI and substantially cleaned up by me.)

I'll send it out later today or tomorrow, but you're welcome to
comment even before I manage to send it.

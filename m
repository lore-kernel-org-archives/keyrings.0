Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915701;
	b=rvHu72KplcdOV1qtDTgCojITaxtgPUYW43W7kcbQHQr1a7AVqrBsaoLyvmaaP+htdDoK
	 lN24+viYraHPqlYLIvY99lJ1a0P6GfDOkrqITItMEn+LEQl1iVRRrH4wCg7O/cFxvvHca
	 AqS9c7AVBr/YBJv03ytQELZIsVatk4hqtHZxbNciexPSiIZL2QIVjxRZRM5TR9cpJ5kg1
	 w3tj5zOBD9KWYlAKC+cNQYCdLV23EmkOnWS9Y8ouHQUmOqFz/m7TbAkEvoRfLuvpw1jLz
	 EJCWm0wqnR9GNuZ+49cO2yNGpRrUKFmvgciACKVOVwPRbSeC0+t+m7CzPovD2CFgrIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
	b=FSE/HnMHIrtG86YXIMOhcUHk875rGWIXn19qfpwED2flhRl+JO6cOQPadpMxP+2h84sc
	 crPKwsZRjFT1gl+HFfzcNYpGRXaa7hN8agMNM86efIAw4otbLiGTDVbqEu9g6MIjf9qVJ
	 F+1PKimtGzsJoFBFOEfSlQGELukfxubuy7sp1vBN1iNlkKSgytt5YAe4gqf0lZPY2nZHf
	 5g5IXizumHhR+rZCY8gAiMl+7j+fAQMI8By+Ck8yeLEzsmr8PhHhr8DIEqfEAg1mIHac9
	 JBw6nKYoJk474LKRAOvPTFwAMoyYhtdWocdIbSfxmpgi/O7jPMfckMfrdnB/YJCg6Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="FPS/IHv7";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA85606A330
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 15:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA85606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FPS/IHv7
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d60183f9so3217433c88.1
        for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 07:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796915700; x=1797520500; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=FPS/IHv7I5SGbolSCzUWlMeTIeSnwDWagZSO7Ib0MLzwCcUGLQf4MgQ1vsY7n3Ch5Z
         Qtdjfn0ey8XuiVgOBFuUibJsGrtWNzp17V4a0FSgu9H+EGz5fyXoZlXQZV/MVB9o0OQ0
         BGjWjTPHKwVMN5yg7n7WfGAzpeFeEwhAIQFTEHCETgOMpHYZEafPlwAm2QslobszE9AE
         ZfcIJnDRchSA3IG3SI5zvvlIxyWFgZ6FTnxINdHOyOXuiUmtMF7EFrDs+NYLHZUsbgHQ
         qdiuFauipl6nDDnYBT3pL0HWOk0xq4H6I0dg8H82zuXpX5yDKC3ZcoM3aooirAAyeFnw
         V3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915700; x=1797520500;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=2ZejPq6LUb8g/jajDDZG+82ij7DdNZgzS+teVF2tlNgONFhfEepMe+MEW6kW9C/TVH
         eqfXAVKxpOw/NwciuZcMIvxgN/017paDKc/z+n1EV49aDsYAgAc722SMHKLyXzOqVh2I
         4QU31RhpldTEo+IWBPajHRRD6Xi+gXAYEk5ahGkkjRRUdgRr4O6ZK1OC6hlZLPUY4GjC
         Oz79gwi4Ip3v86HabNeUL8Nz+tu6RZCVkTQjws/FKJCiL7fDhGNqbIJ2lG7MpqV4zAC1
         jkrXuu30IRb0kEPD3Dm/3N9pfgAcvV6v4IKG/ahR/k587kavzvbcw6e61M8ogLDn7Js0
         7pvA==
X-Forwarded-Encrypted: i=1; AL+hErG3LpYpDYU++Y1gJYkhhGYw9wPo7fppT84NU16bjy0t0GDCdCwINACcXVVF6Fxgtotcj4EJv1niIQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8OvTB4XkKsjQEBT+vWRezOzRfkhnA6oE13zp7A/LtALvZVzAk0
	rfNPcy3xSE8ENFE7r6tYAzCkct1dPww0IRNzJVnVy8XmSwqrOnwwkNs5V9rQ84r9Dw==
X-Gm-Gg: AZFdTZfKa4WxznASh/IUtjGcc7E3OSYGAmlC1GaO1uDPjw58P2x9jenP7R0qfQu9D0D
	NISrZlKGkTG9xgVjZ+qJF9bOGl6ohF7/ciSqghEQH+efwdEd0ZLM2go/u8zpw8xXzi7KRJrll4S
	NxE488t0gPyLOTourEu684FN19Vy58ArxS720Xq24KJrXx03o2We6EUBAE8iNoAYunoyu26HU4d
	32dAsEpdAwEgAXsG6WXBG4Bnwj4vna1J03Mc8A0SrmgoVooykKdOqtD6LM9zeS25lcEwiz4ePdN
	hkiOImUI+H618MNd1upO7RxJBaRx6W8fF8KAAPKQAs9czJm9lxnYON/rQyl7vFjTGWg3HstsPw2
	2Wx40OPrU+mbSCmcfBesg2+KTFH9BaoEMNIC9aSwnRhyVCVnNVDhw7KCLKDgVxWM83yjoQDPTVA
	6/Ve6jAqsB2Xj1ZCIwPmPKCdSinDpu8YWyETiEkaU7oqx51FbjNQ93LzdZSmihqaSNP5UfTsL+j
	wNG1QLsaRyUHNX3kVCkZuwZYbqen2iwwicfTbi5YOb9AXJHJLlU7rbXEcQWnCklsklzLCb6BmXO
	Sl+OzB5b7OFroSkemY0gsejS7B7LPT8FipuCVasNmKX9loXw1xUmp6nAYLdaGm2GUPOr3Q==
X-Received: by 2002:a05:701b:4246:20b0:15d:fb47:4268 with SMTP id a92af1059eb24-1b5fe8a361emr5260446c88.21.1796915699610;
        Thu, 10 Dec 2026 07:14:59 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm18680157c88.6.2026.12.10.07.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:14:58 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces)
Date: Thu, 10 Dec 2026 07:14:46 -0800
Message-Id: <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
Cc: Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>,
 Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>,
 Linux FS Devel <linux-fsdevel@vger.kernel.org>,
 LSM List <linux-security-module@vger.kernel.org>,
 Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
 keyrings@vger.kernel.org,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 linux-kselftest@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
To: Christian Brauner <brauner@kernel.org>
X-Mailer: iPhone Mail (24B156)



> On Dec 10, 2026, at 6:27=E2=80=AFAM, Christian Brauner <brauner@kernel.org=
> wrote:
>=20
> =EF=BB=BFOn Tue, Dec 01, 2026 at 02:38:33PM -0800, Andy Lutomirski wrote:
>> I'm thinking that this isn't a problem (except with LSMs, and I have
>> that covered).  So I actually suggest relaxing the rule so that
>> CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
>> allowed, mostly for consistency.  (I'm less comfortable with it
>> without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
>> least the way I've structured it.)
>>=20
>> What do you think?
>=20
> Yeah, that sounds totally fine. The caller owns the new user namespace.
> Which means they have CAP_KILL over everything. So they can already
> kill(2) whatever autokill would kill.

I feel silly :)  I came up with a far more elaborate argument that the calle=
r could still kill the target, but yours is much more straightforward.  I=E2=
=80=99ll update the comments and such and send it out.


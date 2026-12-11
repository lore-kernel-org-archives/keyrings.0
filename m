Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977231;
	b=47XaH6rR4YceWUjial8c/XSRT3S2u7vzluxbl7WVAlvKycNgTML7JITwjtqDGbomy0XM
	 maM6T51vEm5geJJLBHS9RPVkABFfPX4T7/JYDyxjNmslpmMWN71tttN1lCgiFWnDKIxsL
	 DgVIeJ2VRGG3o8mtHf1GEMiRUhqnQnrLApppbwosjLHr95JlcTo91a6oClfAI3FJ2VQzn
	 7WALQvZd8+PHj6kIwCFeWPKiGQB1bCXxflTZ1BBDf/BAQgUAHjC8G+ATEu4+27ak5ZDVf
	 zt4aEHnqWZgDYpzCAkG3JF0dr/kmp+WmEh/K38MhLnawzxlX2yKGXGmxyQwOPZ0Rfrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977231;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=0u592LhIWLCneX0fm+XSSvPbJg9YCgATC8H9n5qeyac=;
	b=MT+4wQw0ksyeiAzVX53rDKSt51FIu1fQ4rRN0xkxiZlkARFKpx5xM6HNfyoYUiPL6zig
	 8jPnNghdxD3QItwCIWaIkljWND0KYvIJ3gmE9EZsYfvV4Qj8vPMVygpB3Axm5MkSLGTQZ
	 xqSM/IL8udlt+WGHjk1hLdRSeF6MNsY9HHOwr07EnRIH39fLIULMpCojHNrh4ZanvGqoJ
	 oNPDSvIz7lY4iISmrkcpgzVNixxNLR8iNb4VGcSk7jTy1m1WUyygyJXexGWO8Q/qyPHpi
	 N6qKHhhuD4qA56+YldRFYrvnTe66X5u8Epcvus1e8h2FGGH8rt6vVSnJ0eHdZX9mZIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zAqkvWwg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ncqmn26c;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zAqkvWwg;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ncqmn26c;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F8C606A31A;
	Fri, 11 Dec 2026 08:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zAqkvWwg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ncqmn26c;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zAqkvWwg;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ncqmn26c
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 65BC021E41;
	Fri, 11 Dec 2026 08:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796977228; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0u592LhIWLCneX0fm+XSSvPbJg9YCgATC8H9n5qeyac=;
	b=zAqkvWwgUmhk/YXVMWng6wTOWZvo1hgYzV7gHin6mFgRxtHywDdN366fK5kt9hSj+iEf9W
	x3vnzKidYOqz8Ruwhef1c1kjI+yWzpn+aPvahgY98s+LGiIG3be656fpgfjaRk/oEsWjTb
	SYJ3uP12xkAWQNSovwwjSr1xaT6go50=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796977228;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0u592LhIWLCneX0fm+XSSvPbJg9YCgATC8H9n5qeyac=;
	b=Ncqmn26c7cqd6SFrJUthuHfJEOkYeurenoa5MAf+XTaw4Bd6c/d+YZiiCXB3V5amkp4g+/
	69cugaikHTeqeuAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796977228; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0u592LhIWLCneX0fm+XSSvPbJg9YCgATC8H9n5qeyac=;
	b=zAqkvWwgUmhk/YXVMWng6wTOWZvo1hgYzV7gHin6mFgRxtHywDdN366fK5kt9hSj+iEf9W
	x3vnzKidYOqz8Ruwhef1c1kjI+yWzpn+aPvahgY98s+LGiIG3be656fpgfjaRk/oEsWjTb
	SYJ3uP12xkAWQNSovwwjSr1xaT6go50=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796977228;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0u592LhIWLCneX0fm+XSSvPbJg9YCgATC8H9n5qeyac=;
	b=Ncqmn26c7cqd6SFrJUthuHfJEOkYeurenoa5MAf+XTaw4Bd6c/d+YZiiCXB3V5amkp4g+/
	69cugaikHTeqeuAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 65CC71352E;
	Fri, 11 Dec 2026 08:20:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 8WqkDkuyG2uFdgAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 11 Dec 2026 08:20:27 +0000
Message-ID: <ea3f8e73-b465-4ca4-80e7-c8e8b0ee916e@suse.de>
Date: Fri, 11 Dec 2026 09:20:26 +0100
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
To: Eric Biggers <ebiggers@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org, Martin Belanger <martin.nvme.dev@gmail.com>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <20261211022427.GA2514083@google.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261211022427.GA2514083@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[20];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,kernel.dk,lst.de,grimberg.me,nvidia.com,redhat.com,lwn.net,linuxfoundation.org,infradead.org,lists.infradead.org,vger.kernel.org,gmail.com];
	RCVD_COUNT_TWO(0.00)[2];
	TAGGED_RCPT(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.79
X-Spam-Flag: NO
X-Spam-Level: 

On 12/11/26 3:24 AM, Eric Biggers wrote:
> On Thu, Dec 10, 2026 at 12:15:05PM +0100, Hannes Reinecke wrote:
>> And, of course, I'd be happy to address any other issues you might have.
> 
> Using the keyring to pass keys by serial is okay if really needed.  The
> main question is whether NVMe needs to hold 'struct key' at runtime.
> 
It needs access to the dhchap secret. And the main point if this series
is to use 'struct key' to hold it, and _not_ the private nvme_dhchap_key 
structure.

> I still think the simplest design is to look up the key once when the
> connect option or sysfs/configfs attribute is written.  The kernel would
> copy the decoded secret into 'struct nvme_dhchap_key', then call
> key_put() right away.
> 
Yes, but that would be counter the original idea of this patchset...

> This is how dm-crypt and fscrypt-provisioning work.  It keeps the
> keyrings subsystem out of the runtime authentication path, and it avoids
> keyring lifetime issues on reconnect and re-authentication, where key
> revocation, expiry, or keyring teardown would otherwise break later
> authentication.
> 
Well, I could to that, and reduce the patchset to do the key conversion
during option parsing / configfs update.
But then I would need to carry the key serial for externally provisioned
keys _anyway_, as I would need to present that one in sysfs / configfs.
Meaning I now have to carry an _additional_ entry in the structures,
which _both_ are capable of carrying the same information.
So from my POV switching over to 'struct key' is better here.

> It still meets both of your requirements:
> 
> - Secrets stay out of command lines, connect strings, config files, and
>    sysfs/configfs output.
> 
> - External provisioning still works the same way: an external daemon
>    loads write-only keys into the keyring, and nvme-cli or
>    nvme-keysd/nvme-discd only passes the key serial.  New connections
>    automatically pick up any updated key from the keyring.
> 
> - For external rotation on the target, nvmet_host is already per host
>    NQN.  nvmet_setup_auth() reloads the key on each connection or
>    re-authentication, so rotating a key is a single configfs write.
> 
> - For external rotation on the host, userspace can scan sysfs for
>    controllers matching the rotated key and write the key serial.  This
>    works for controllers in a reconnect loop too, since sysfs store
>    updates the key even when the controller is not live.
> 
>    This is no worse than keyctl update for live controllers or rollback.
>    keyctl update does not trigger re-authentication by itself, so
>    userspace already has to iterate matching controllers via sysfs and
>    handle partial failures either way.  The only case where keyctl update
>    avoids touching sysfs is if you wait for controllers to reconnect on
>    their own.
> 
> The tradeoff is just some extra glue in userspace.
> nvme-keysd/nvme-discd or a helper needs sysfs/configfs access to push
> rotations to existing controllers, and it has to account for concurrent
> connects.
> 
> Even if you stick with holding 'struct key' so the kernel picks up
> keyctl updates automatically, several issues raised on v6 are still
> unaddressed in v8:
> 
> - Raw secrets shouldn't be put in ".nvme".
> 
Hmm. I guess I could use the 'struct key' as the reference instead
of the key serial, that would avoid the need for having to store
auto-generated keys in the keyring.

> - "dhchap" keys should be write-only, with no ->read method.
> 
This is actually a compat mechanism to be consistent with current
usage of 'dhchap_secret' and 'dhchap_ctrl_secret' sysfs attributes.
Current user-space expects it, so changing that will break userspace.

I'd be happy to get rid of that, too ...

> - nvmet's dhchap_key and dhchap_ctrl_key configfs attributes should be
>    mode 0600.
> 
Not an issue, will be doing that.

> - ".nvme" key description lookup should be dropped.  Userspace can
>    resolve descriptions to serials.
> 
You are right, the key description is pretty meaningless for
auto-generated dhchap keys. I just added it for completeness,
so I guess I can drop it.

> New issues since v6:
> 
> - Key lookup should use lookup_user_key(serial, 0, KEY_NEED_SEARCH) so
>    permission checks aren't bypassed.  Sashiko already flagged this and
>    it was wrongly dismissed (all callers of nvme_auth_extract_key() run
>    in userspace syscall context, not a kernel task).
> 
Okay, can do that. Was actually a carry-over from the patch series;
before the patch introducing key parsing on the command line / configfs
we did run in kernel context. But okey, I'll be switching over to that.

> - If keeping 'struct key', then nvmf_ctrl_options and nvmet_host should
>    hold a 'struct key *' instead of a bare serial number.
> 
See above. Will be doing that.

> - Overloading the host's dhchap_secret and the target's dhchap_key with
>    serials, descriptions, and raw secrets creates parsing ambiguities.
>    Separate key-serial options like tls_key=%d would be much cleaner.
> 
I primarily did that to act as a drop-in replacement with current 
userspace. But sure I could introduce additional options.

> With these changes, DH-HMAC-CHAP no longer needs ".nvme" at all.  That
> should simplify the series considerably, and copying the secret out up
> front would simplify it even further.
> 
See above for the reasoning why I would like to stay with 'struct key'.

> Please also send the independent patches 2-5 and 12 separately.
> 
Sure, can do.

Thanks for your feedback. Much appreciated.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
